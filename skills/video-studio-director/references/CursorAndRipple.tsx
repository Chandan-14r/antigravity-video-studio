// Magnetic cursor + tactile click-ripple overlay (0.86x press dip + expanding emerald ring).
import React from "react";
import { interpolate } from "remotion";

export const CursorAndRipple: React.FC<{
  x: number;
  y: number;
  opacity: number;
  press?: number;
  rippleOrigin?: { x: number; y: number; localFrame: number } | null;
  accentColor?: string;
}> = ({ x, y, opacity, press = 0, rippleOrigin, accentColor = "#34e095" }) => {
  const rippleOp =
    rippleOrigin && rippleOrigin.localFrame >= 0 && rippleOrigin.localFrame <= 28
      ? interpolate(rippleOrigin.localFrame, [0, 28], [0.85, 0], { extrapolateRight: "clamp" })
      : 0;
  const rippleScale =
    rippleOrigin && rippleOrigin.localFrame >= 0 && rippleOrigin.localFrame <= 28
      ? interpolate(rippleOrigin.localFrame, [0, 28], [0.35, 2.05], { extrapolateRight: "clamp" })
      : 0.35;

  return (
    <>
      {rippleOrigin && rippleOp > 0.01 && (
        <div
          style={{
            position: "absolute",
            left: rippleOrigin.x,
            top: rippleOrigin.y,
            width: 44,
            height: 44,
            borderRadius: "50%",
            border: `2.5px solid ${accentColor}`,
            background: "rgba(52, 224, 149, 0.24)",
            transform: `translate(-50%, -50%) scale(${rippleScale})`,
            opacity: rippleOp,
            pointerEvents: "none",
            zIndex: 90,
          }}
        />
      )}
      {opacity > 0.01 && (
        <svg
          width="30"
          height="34"
          viewBox="0 0 32 36"
          fill="none"
          style={{
            position: "absolute",
            left: x - 4,
            top: y - 4,
            opacity,
            transform: `scale(${1 - press * 0.14})`,
            transformOrigin: "4px 4px",
            filter: "drop-shadow(0 6px 12px rgba(0,0,0,0.65))",
            pointerEvents: "none",
            zIndex: 95,
          }}
        >
          <path
            d="M4 3L27 19L16.5 20.5L21 31L16.5 33L12 22.5L4 28V3Z"
            fill="#ffffff"
            stroke="#0b0f16"
            strokeWidth="2.1"
            strokeLinejoin="round"
          />
        </svg>
      )}
    </>
  );
};
