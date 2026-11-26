{
  description = "minimal finix plymouth theme";
  outputs = _: {
    overlays.default = final: _: {
      finix-plymouth = final.callPackage ./. { };
    };
  };
}
