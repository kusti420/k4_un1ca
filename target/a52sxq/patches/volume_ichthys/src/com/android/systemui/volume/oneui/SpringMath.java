package com.android.systemui.volume.oneui;

/**
 * The two spring engines IchthysOS's volume dialog animates with, as their math (no Android): Compose's
 * (androidx.compose.animation.core SpringSimulation + SpringEstimation, used by animateFloatAsState / Animatable:
 * the fill and the squish) and androidx.dynamicanimation's (SpringForce + SpringAnimation's equilibrium test, used by
 * the show slide and the overscroll). Both are the same damped oscillator; they differ in how an animation ends.
 * Ported from the Compose 1.12 / dynamicanimation sources the IchthysOS build uses (prebuilts/sdk).
 */
public final class SpringMath {
    private SpringMath() {}

    /** Compose Spring.DefaultDisplacementThreshold (animateFloatAsState / Animatable(Float) visibility threshold). */
    public static final float COMPOSE_DEFAULT_THRESHOLD = 0.01f;

    /** {value, velocity} after timeElapsedMs from (lastDisplacement, lastVelocity) toward finalPosition. */
    public static float[] updateValues(float finalPosition, float stiffness, float dampingRatio,
            float lastDisplacement, float lastVelocity, double timeElapsedMs) {
        double naturalFreq = Math.sqrt(stiffness);
        double adjustedDisplacement = lastDisplacement - finalPosition;
        double deltaT = timeElapsedMs / 1000.0; // unit: seconds
        double dampingRatioSquared = dampingRatio * (double) dampingRatio;
        double r = -dampingRatio * naturalFreq;
        double displacement;
        double currentVelocity;
        if (dampingRatio > 1) {
            // Over damping
            double s = naturalFreq * Math.sqrt(dampingRatioSquared - 1);
            double gammaPlus = r + s;
            double gammaMinus = r - s;
            double coeffB = (gammaMinus * adjustedDisplacement - lastVelocity) / (gammaMinus - gammaPlus);
            double coeffA = adjustedDisplacement - coeffB;
            displacement = coeffA * Math.exp(gammaMinus * deltaT) + coeffB * Math.exp(gammaPlus * deltaT);
            currentVelocity = coeffA * gammaMinus * Math.exp(gammaMinus * deltaT)
                    + coeffB * gammaPlus * Math.exp(gammaPlus * deltaT);
        } else if (dampingRatio == 1.0f) {
            // Critically damped
            double coeffA = adjustedDisplacement;
            double coeffB = lastVelocity + naturalFreq * adjustedDisplacement;
            double nFdT = -naturalFreq * deltaT;
            displacement = (coeffA + coeffB * deltaT) * Math.exp(nFdT);
            currentVelocity = ((coeffA + coeffB * deltaT) * Math.exp(nFdT) * (-naturalFreq)) + coeffB * Math.exp(nFdT);
        } else {
            double dampedFreq = naturalFreq * Math.sqrt(1 - dampingRatioSquared);
            // Underdamped
            double cosCoeff = adjustedDisplacement;
            double sinCoeff = (1 / dampedFreq) * ((-r * adjustedDisplacement) + lastVelocity);
            double dFdT = dampedFreq * deltaT;
            displacement = Math.exp(r * deltaT) * (cosCoeff * Math.cos(dFdT) + sinCoeff * Math.sin(dFdT));
            currentVelocity = displacement * r + (Math.exp(r * deltaT)
                    * ((-dampedFreq * cosCoeff * Math.sin(dFdT) + dampedFreq * sinCoeff * Math.cos(dFdT))));
        }
        return new float[] {(float) (displacement + finalPosition), (float) currentVelocity};
    }

    /**
     * Compose FloatSpringSpec.getDurationNanos / 1e6: estimateAnimationDurationMillis(stiffness, dampingRatio,
     * initialDisplacement = (initial - target) / threshold, initialVelocity = v / threshold, delta = 1).
     */
    public static long composeDurationMillis(float stiffness, float dampingRatio, float initialValue,
            float targetValue, float initialVelocity, float visibilityThreshold) {
        if (dampingRatio == 0f) return Long.MAX_VALUE / 1_000_000;
        return estimateAnimationDurationMillis(stiffness, dampingRatio,
                initialVelocity / (double) visibilityThreshold, (initialValue - targetValue) / (double) visibilityThreshold,
                1.0);
    }

    static long estimateAnimationDurationMillis(double stiffness, double dampingRatio, double initialVelocity,
            double initialDisplacement, double delta) {
        double dampingCoefficient = 2.0 * dampingRatio * Math.sqrt(stiffness);
        double partialRoot = dampingCoefficient * dampingCoefficient - 4.0 * stiffness;
        double partialRootReal = partialRoot < 0.0 ? 0.0 : Math.sqrt(partialRoot);
        double partialRootImaginary = partialRoot < 0.0 ? Math.sqrt(Math.abs(partialRoot)) : 0.0;
        double firstRootReal = (-dampingCoefficient + partialRootReal) * 0.5;
        double firstRootImaginary = partialRootImaginary * 0.5;
        double secondRootReal = (-dampingCoefficient - partialRootReal) * 0.5;
        return estimateDurationInternal(firstRootReal, firstRootImaginary, secondRootReal, dampingRatio,
                initialVelocity, initialDisplacement, delta);
    }

    private static long estimateDurationInternal(double firstRootReal, double firstRootImaginary,
            double secondRootReal, double dampingRatio, double initialVelocity, double initialPosition,
            double delta) {
        if (initialPosition == 0.0 && initialVelocity == 0.0) return 0L;
        double v0 = initialPosition < 0 ? -initialVelocity : initialVelocity;
        double p0 = Math.abs(initialPosition);
        double t;
        if (dampingRatio > 1.0) {
            t = estimateOverDamped(firstRootReal, secondRootReal, p0, v0, delta);
        } else if (dampingRatio < 1.0) {
            t = estimateUnderDamped(firstRootReal, firstRootImaginary, p0, v0, delta);
        } else {
            t = estimateCriticallyDamped(firstRootReal, p0, v0, delta);
        }
        return (long) (t * 1000.0);
    }

    private static double estimateUnderDamped(double r, double firstRootImaginary, double p0, double v0,
            double delta) {
        double c1 = p0;
        double c2 = (v0 - r * c1) / firstRootImaginary;
        double c = Math.sqrt(c1 * c1 + c2 * c2);
        return Math.log(delta / c) / r;
    }

    private static boolean notFinite(double d) {
        return Double.isNaN(d) || Double.isInfinite(d);
    }

    private static double estimateCriticallyDamped(double r, double p0, double v0, double delta) {
        double c1 = p0;
        double c2 = v0 - r * c1;
        double t1 = Math.log(Math.abs(delta / c1)) / r;
        double guess = Math.log(Math.abs(delta / c2));
        double tt = guess;
        for (int i = 0; i <= 5; i++) tt = guess - Math.log(Math.abs(tt / r));
        double t2 = tt / r;
        double tCurr = notFinite(t1) ? t2 : notFinite(t2) ? t1 : Math.max(t1, t2);
        double tInflection = -(r * c1 + c2) / (r * c2);
        double xInflection = c1 * Math.exp(r * tInflection) + c2 * tInflection * Math.exp(r * tInflection);
        double signedDelta;
        if (Double.isNaN(tInflection) || tInflection <= 0.0) {
            signedDelta = -delta;
        } else if (tInflection > 0.0 && -xInflection < delta) {
            if (c2 < 0 && c1 > 0) tCurr = 0.0;
            signedDelta = -delta;
        } else {
            tCurr = -(2.0 / r) - (c1 / c2);
            signedDelta = delta;
        }
        double tDelta = Double.MAX_VALUE;
        int iterations = 0;
        while (tDelta > 0.001 && iterations < 100) {
            iterations++;
            double tLast = tCurr;
            double fn = (c1 + c2 * tCurr) * Math.exp(r * tCurr) + signedDelta;
            double fnPrime = (c2 * (r * tCurr + 1) + c1 * r) * Math.exp(r * tCurr);
            tCurr = tCurr - fn / fnPrime;
            tDelta = Math.abs(tLast - tCurr);
        }
        return tCurr;
    }

    private static double estimateOverDamped(double r1, double r2, double p0, double v0, double delta) {
        double c2 = (r1 * p0 - v0) / (r1 - r2);
        double c1 = p0 - c2;
        double t1 = Math.log(Math.abs(delta / c1)) / r1;
        double t2 = Math.log(Math.abs(delta / c2)) / r2;
        double tCurr = notFinite(t1) ? t2 : notFinite(t2) ? t1 : Math.max(t1, t2);
        double tInflection = Math.log((c1 * r1) / (-c2 * r2)) / (r2 - r1);
        double xInflection = c1 * Math.exp(r1 * tInflection) + c2 * Math.exp(r2 * tInflection);
        double signedDelta;
        if (Double.isNaN(tInflection) || tInflection <= 0.0) {
            signedDelta = -delta;
        } else if (tInflection > 0.0 && -xInflection < delta) {
            if (c2 > 0.0 && c1 < 0.0) tCurr = 0.0;
            signedDelta = -delta;
        } else {
            tCurr = Math.log(-(c2 * r2 * r2) / (c1 * r1 * r1)) / (r1 - r2);
            signedDelta = delta;
        }
        if (Math.abs(c1 * r1 * Math.exp(r1 * tCurr) + c2 * r2 * Math.exp(r2 * tCurr)) < 0.0001) return tCurr;
        double tDelta = Double.MAX_VALUE;
        int iterations = 0;
        while (tDelta > 0.001 && iterations < 100) {
            iterations++;
            double tLast = tCurr;
            double fn = c1 * Math.exp(r1 * tCurr) + c2 * Math.exp(r2 * tCurr) + signedDelta;
            double fnPrime = c1 * r1 * Math.exp(r1 * tCurr) + c2 * r2 * Math.exp(r2 * tCurr);
            tCurr = tCurr - fn / fnPrime;
            tDelta = Math.abs(tLast - tCurr);
        }
        return tCurr;
    }

    /**
     * dynamicanimation SpringAnimation.isAtEquilibrium: |velocity| < velocityThreshold and |value - final| <
     * valueThreshold, valueThreshold = minimumVisibleChange * 0.75 (THRESHOLD_MULTIPLIER), velocityThreshold =
     * valueThreshold * 62.5 (1000 / 16).
     */
    public static boolean dynAtEquilibrium(float value, float velocity, float finalPosition,
            float minimumVisibleChange) {
        float valueThreshold = minimumVisibleChange * 0.75f;
        float velocityThreshold = valueThreshold * 62.5f;
        return Math.abs(velocity) < velocityThreshold && Math.abs(value - finalPosition) < valueThreshold;
    }
}
