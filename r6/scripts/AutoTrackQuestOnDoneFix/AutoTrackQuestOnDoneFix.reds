@addMethod(JournalManager)
private final func GetTopQuest(entry: wref<JournalEntry>) -> wref<JournalQuest> {
  let q: wref<JournalQuest>;
  let tmp: wref<JournalEntry> = entry;
  while IsDefined(tmp) && !IsDefined(q) {
    if IsDefined(tmp as JournalQuest) {
      q = tmp as JournalQuest;
    } else {
      tmp = this.GetParentEntry(tmp);
    };
  };
  return q;
}

@wrapMethod(JournalManager)
public final func TrackEntry(entry: wref<JournalEntry>) -> Void {
  let currentTracked: wref<JournalEntry> = this.GetTrackedEntry();

  // If currently not tracking anything, forbid auto-tracking
  // Doesnt affect manual tracking
  if !IsDefined(currentTracked) {
    return;
  }

  // If currently tracking something, only allow auto-tracking if the new entry is in the same quest as the currently tracked one.
  if IsDefined(currentTracked) && currentTracked != entry {
    let currentParent: wref<JournalQuest> = this.GetTopQuest(currentTracked);
    let incomingParent: wref<JournalQuest> = this.GetTopQuest(entry);

    if IsDefined(currentParent) && IsDefined(incomingParent) && currentParent != incomingParent {
      return; 
    };
  };

  wrappedMethod(entry);
}

@wrapMethod(JournalManager)
public final func TrackPrevNextEntry(next: Bool) -> Void {
  let before: wref<JournalEntry> = this.GetTrackedEntry();
  
  // Forbid auto-tracking if not currently tracking anything
  if !IsDefined(before) {
    return;
  }

  wrappedMethod(next);
}
