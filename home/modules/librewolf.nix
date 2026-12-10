_:
{
  programs.librewolf = {
    enable = true;
    # resistFingerprinting breaks YouTube playback after seeking
    settings."privacy.resistFingerprinting" = false;
  };
}
