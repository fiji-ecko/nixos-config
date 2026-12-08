{
    hardware.opengl = {
        enable = true;
        driSupport = true;        # для 64-битных систем
        driSupport32Bit = true;   # КРИТИЧНО для Steam! Исправляет glXChooseVisual failed
    };
}
