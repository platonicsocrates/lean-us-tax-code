import Std

namespace Tax

/-- A key is the unsigned, big-endian UTF-8 representation of a canonical address.
    Every address begins with a nonzero byte. The extract and the CSV retain the text. -/
abbrev Key := Nat

inductive Outcome where
  | present | marked | grouped | multiple | absent
  deriving DecidableEq, Repr

structure Bounds where
  statute : Nat
  regulations : Nat
  notes : Nat
  occurrences : Nat

/-- Mark 0 denotes a direct unmarked target, 1 a source-marked target, and
    2 a range alias. Each witness points back to its source table and row. -/
structure Target where
  mark : Nat
  source : Nat -- 0 = statute, 1 = regulations, 2 = note
  row : Nat
  deriving DecidableEq

def Target.inBounds (t : Target) (b : Bounds) : Bool :=
  t.mark ≤ 2 && t.source ≤ 2 && 0 < t.row &&
    t.row ≤ (if t.source == 0 then b.statute else if t.source == 1 then b.regulations else b.notes)

def classify : List Target → Outcome
  | [] => .absent
  | [t] => if t.mark = 0 then .present else if t.mark = 1 then .marked else .grouped
  | _ :: _ :: _ => .multiple

inductive Index where
  | nil
  | node (key : Key) (records : List Target) (left right : Index)

def Index.find (tree : Index) (key : Key) : List Target :=
  match tree with
  | .nil => []
  | .node p rs l r =>
    if key < p then l.find key else if p < key then r.find key else rs

def Index.ordered (b : Bounds) : Index → Nat → Nat → Bool
  | .nil, _, _ => true
  | .node p rs l r, lo, hi =>
    decide (lo ≤ p ∧ p < hi ∧ rs ≠ [] ∧ rs.all (fun t => t.inBounds b) = true
      ∧ l.ordered b lo p = true ∧ r.ordered b (p + 1) hi = true)

structure Query where
  key : Key
  occurrences : List Nat
  verdict : Outcome

def Query.copies (q : Query) := q.occurrences.length

def idsOK (limit : Nat) : Nat → List Nat → Bool
  | _, [] => true
  | last, i :: rest => last < i && i ≤ limit && idsOK limit i rest

def Query.valid (q : Query) (b : Bounds) (idx : Index) (lo hi : Nat) : Bool :=
  idsOK b.occurrences 0 q.occurrences &&
  decide (lo ≤ q.key ∧ q.key < hi ∧ 0 < q.copies ∧ classify (idx.find q.key) = q.verdict)

structure Counts where
  present : Nat := 0
  marked : Nat := 0
  grouped : Nat := 0
  multiple : Nat := 0
  absent : Nat := 0
  duplicateStatute : Nat := 0
  duplicateRegulation : Nat := 0
  deriving DecidableEq, Repr

def Counts.add (a b : Counts) : Counts :=
  ⟨a.present+b.present, a.marked+b.marked, a.grouped+b.grouped,
   a.multiple+b.multiple, a.absent+b.absent,
   a.duplicateStatute+b.duplicateStatute, a.duplicateRegulation+b.duplicateRegulation⟩

def count : List Query → Counts
  | [] => {}
  | q :: qs =>
    let s := count qs
    match q.verdict with
    | .present => { s with present := s.present + q.copies }
    | .marked => { s with marked := s.marked + q.copies }
    | .grouped => { s with grouped := s.grouped + q.copies }
    | .multiple => { s with multiple := s.multiple + q.copies }
    | .absent => { s with absent := s.absent + q.copies }

/-- Count addresses with at least two direct witnesses in this document.
    Range aliases and local footnote anchors do not count as duplicate law addresses. -/
def Index.duplicates (doc : Nat) : Index → Nat
  | .nil => 0
  | .node _ rs l r =>
    (if 2 ≤ (rs.filter (fun t => t.mark < 2 && t.source == doc)).length then 1 else 0)
    + l.duplicates doc + r.duplicates doc

def blockCounts (idx : Index) (qs : List Query) : Counts :=
  { count qs with duplicateStatute := idx.duplicates 0, duplicateRegulation := idx.duplicates 1 }

inductive Book where
  | leaf (index : Index) (queries : List Query)
  | join (cut : Nat) (left right : Book)

def Book.find : Book → Key → List Target
  | .leaf i _, k => i.find k
  | .join cut l r, k => if k < cut then l.find k else r.find k

def Book.containsQuery : Book → Query → Prop
  | .leaf _ qs, q => q ∈ qs
  | .join _ l r, q => l.containsQuery q ∨ r.containsQuery q

/-- Each leaf checks two separately generated input streams. The split points
    force a disjoint key space and compose the leaf results into one theorem. -/
inductive Verified (bounds : Bounds) : Book → Nat → Nat → Counts → Prop
  | leaf {idx qs lo hi s} (order : Index.ordered bounds idx lo hi = true)
      (claims : qs.all (fun q => Query.valid q bounds idx lo hi) = true)
      (counts : blockCounts idx qs = s) : Verified bounds (.leaf idx qs) lo hi s
  | join {cut l r lo hi a b} (lc : lo ≤ cut) (rc : cut ≤ hi)
      (left : Verified bounds l lo cut a) (right : Verified bounds r cut hi b) :
      Verified bounds (.join cut l r) lo hi (a.add b)

/-- A claim carried by ANY verified book agrees with a lookup in the entire
    book. This also covers negative and ambiguous results. -/
theorem Verified.sound {bounds book lo hi counts} (h : Verified bounds book lo hi counts)
    {q : Query} (hq : book.containsQuery q) :
    lo ≤ q.key ∧ q.key < hi ∧ 0 < q.copies ∧ classify (book.find q.key) = q.verdict := by
  induction h with
  | leaf order claims counts =>
    exact of_decide_eq_true (Bool.and_eq_true_iff.mp (List.all_eq_true.mp claims q hq)).2
  | @join cut l r lo hi a b lc rc hl hr il ir =>
    cases hq with
    | inl left =>
      obtain ⟨low, high, pos, ok⟩ := il left
      exact ⟨low, Nat.lt_of_lt_of_le high rc, pos, by simpa [Book.find, high] using ok⟩
    | inr right =>
      obtain ⟨low, high, pos, ok⟩ := ir right
      exact ⟨Nat.le_trans lc low, high, pos, by simpa [Book.find, Nat.not_lt.mpr low] using ok⟩

/-- Rows use implicit consecutive identifiers in source order. A reference to
    an earlier positive ordinal is an existing parent and cannot form a cycle.
    Kinds 0..5 describe the statute, 6..9 the regulatory volume forest. -/
structure Shape where
  parent : Nat
  kind : Nat
  paragraphs : Nat

def shapeOK (reg : Bool) : List Shape → Nat → Bool
  | [], _ => true
  | n :: ns, i =>
    let root := if reg then n.kind == 6 else i == 1
    let kindOK := if reg then 6 ≤ n.kind && n.kind ≤ 9 else n.kind ≤ 5 && ((n.kind == 0) == (i == 1))
    let parentOK := if root then n.parent == 0 else 0 < n.parent && n.parent < i
    kindOK && parentOK && (n.paragraphs == 0 || n.kind == 7 || n.kind == 8) && shapeOK reg ns (i+1)

structure Inventory where
  nodes : Nat := 0
  sections : Nat := 0
  markedSections : Nat := 0
  subdivisions : Nat := 0
  paragraphs : Nat := 0
  roots : Nat := 0
  deriving DecidableEq, Repr

def Inventory.add (a b : Inventory) : Inventory :=
  ⟨a.nodes+b.nodes, a.sections+b.sections, a.markedSections+b.markedSections,
   a.subdivisions+b.subdivisions, a.paragraphs+b.paragraphs, a.roots+b.roots⟩

def inventory : List Shape → Inventory
  | [] => {}
  | n :: ns =>
    let s := inventory ns
    ⟨s.nodes+1, s.sections+(if [1,2,7,8].contains n.kind then 1 else 0),
      s.markedSections+(if n.kind == 2 || n.kind == 8 then 1 else 0),
      s.subdivisions+(if n.kind == 3 then 1 else 0), s.paragraphs+n.paragraphs,
      s.roots+(if n.parent == 0 then 1 else 0)⟩

inductive Outline where
  | leaf (rows : List Shape)
  | join (left right : Outline)

inductive WellFormed (reg : Bool) : Outline → Nat → Nat → Inventory → Prop
  | leaf {rows start stop s} (ok : shapeOK reg rows start = true)
      (endAt : start + rows.length = stop) (totals : inventory rows = s) :
      WellFormed reg (.leaf rows) start stop s
  | join {l r lo mid hi a b} (left : WellFormed reg l lo mid a)
      (right : WellFormed reg r mid hi b) :
      WellFormed reg (.join l r) lo hi (a.add b)

end Tax

namespace Tax

def encodeKey (s : String) : Nat :=
  s.toUTF8.data.foldl (fun n b => n * 256 + b.toNat) 0

def Book.totals : Book → Counts
  | .leaf idx qs => blockCounts idx qs
  | .join _ l r => l.totals.add r.totals

theorem Verified.totals {bounds book lo hi totals} (h : Verified bounds book lo hi totals) :
    book.totals = totals := by
  induction h with
  | leaf order claims counts => exact counts
  | join lc rc hl hr il ir => simp [Book.totals, il, ir]

end Tax

namespace Tax

/-- Extensional membership ignores tree routing and searches BOTH children. -/
def Index.hasTarget : Index → Key → Target → Prop
  | .nil, _, _ => False
  | .node p rs l r, k, t => (p = k ∧ t ∈ rs) ∨ l.hasTarget k t ∨ r.hasTarget k t

theorem Index.member_bounds {b idx lo hi k t} (h : Index.ordered b idx lo hi = true)
    (mem : idx.hasTarget k t) : lo ≤ k ∧ k < hi := by
  induction idx generalizing lo hi with
  | nil => contradiction
  | node p rs l r il ir =>
    obtain ⟨low, high, _, _, hl, hr⟩ := of_decide_eq_true h
    rcases mem with ⟨rfl,_⟩ | ml | mr
    · exact ⟨low,high⟩
    · obtain ⟨a,b⟩ := il hl ml
      exact ⟨a, Nat.lt_trans b high⟩
    · obtain ⟨a,b⟩ := ir hr mr
      exact ⟨Nat.le_trans low (Nat.le_trans (Nat.le_succ p) a), b⟩

theorem Index.find_iff {b idx lo hi k t} (h : Index.ordered b idx lo hi = true) :
    t ∈ idx.find k ↔ idx.hasTarget k t := by
  induction idx generalizing lo hi with
  | nil => simp [Index.find,Index.hasTarget]
  | node p rs l r il ir =>
    obtain ⟨_, _, _, _, hl, hr⟩ := of_decide_eq_true h
    by_cases lt : k < p
    · have noR : ¬r.hasTarget k t := fun m => by
        obtain ⟨low, _⟩ := member_bounds hr m
        exact Nat.not_le_of_lt lt (Nat.le_trans (Nat.le_succ p) low)
      simp [Index.find, Index.hasTarget, lt, Nat.ne_of_gt lt, noR, il hl]
    · by_cases gt : p < k
      · have noL : ¬l.hasTarget k t := fun m => by
          obtain ⟨_, high⟩ := member_bounds hl m
          exact Nat.lt_asymm high gt
        simp [Index.find, Index.hasTarget, lt, gt, Nat.ne_of_lt gt, noL, ir hr]
      · have eq : p = k := Nat.le_antisymm (Nat.le_of_not_gt lt) (Nat.le_of_not_gt gt)
        have noL : ¬l.hasTarget k t := fun m => by
          obtain ⟨_, high⟩ := member_bounds hl m
          exact lt high
        have noR : ¬r.hasTarget k t := fun m => by
          obtain ⟨low, _⟩ := member_bounds hr m
          exact gt (Nat.lt_of_succ_le low)
        simp [Index.find, Index.hasTarget, lt, gt, eq, noL, noR]

def Book.hasTarget : Book → Key → Target → Prop
  | .leaf i _, k, t => i.hasTarget k t
  | .join _ l r, k, t => l.hasTarget k t ∨ r.hasTarget k t

theorem Verified.member_bounds {d book lo hi s k t} (h : Verified d book lo hi s)
    (mem : book.hasTarget k t) : lo ≤ k ∧ k < hi := by
  induction h with
  | leaf order claims counts => exact Index.member_bounds order mem
  | join lc rc hl hr il ir =>
    rcases mem with ml | mr
    · obtain ⟨a,b⟩ := il ml
      exact ⟨a, Nat.lt_of_lt_of_le b rc⟩
    · obtain ⟨a,b⟩ := ir mr
      exact ⟨Nat.le_trans lc a, b⟩

/-- A lookup succeeds exactly for the corresponding records anywhere in the
    complete book. An empty lookup therefore certifies absence from the index. -/
theorem Verified.lookup_iff {d book lo hi s k t} (h : Verified d book lo hi s) :
    t ∈ book.find k ↔ book.hasTarget k t := by
  induction h with
  | leaf order claims counts => exact Index.find_iff order
  | @join cut l r lo hi a b lc rc hl hr il ir =>
    by_cases lt : k < cut
    · have noR : ¬r.hasTarget k t := fun m => by
        obtain ⟨low,_⟩ := hr.member_bounds m
        exact Nat.not_le_of_lt lt low
      simp [Book.find, Book.hasTarget, lt, noR, il]
    · have noL : ¬l.hasTarget k t := fun m => by
        obtain ⟨_,high⟩ := hl.member_bounds m
        exact lt high
      simp [Book.find, Book.hasTarget, lt, noL, ir]

end Tax

namespace Tax

/-- A bit at ordinal n represents occurrence n in the original-order ledger.
    unique is false as soon as a row is seen twice, including across shards. -/
structure Coverage where
  bits : Nat
  unique : Bool
  deriving DecidableEq

def Coverage.insert (s : Coverage) (i : Nat) : Coverage :=
  ⟨s.bits ||| (1 <<< i), s.unique && !(s.bits.testBit i)⟩

def Coverage.merge (a b : Coverage) : Coverage :=
  ⟨a.bits ||| b.bits, a.unique && b.unique && ((a.bits &&& b.bits) == 0)⟩

def Book.coverage : Book → Coverage
  | .leaf _ qs => qs.foldl (fun s q => q.occurrences.foldl Coverage.insert s) ⟨0,true⟩
  | .join _ l r => l.coverage.merge r.coverage

end Tax
