# pypurs: raw
def assertImpl(msg):
    def _g(success):
        def _eff():
            if not success:
                raise RuntimeError(msg)

        return _eff

    return _g


def checkThrows(fn):
    def _eff():
        try:
            fn()
            return False
        except Exception:
            return True

    return _eff
