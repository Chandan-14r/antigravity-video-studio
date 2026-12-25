// High-visibility broadcast-grade feature explainer cards for 1920x1080 video (18px title / 19.5px body).
// Place every item in a measured empty safe zone (clear of composers, minimaps, buttons, cursor, and descenders).
import React from "react";
import { AbsoluteFill, Easing, interpolate, useCurrentFrame } from "remotion";

export type CaptionItem = {
  from: number;   // frames @ composition fps
  to: number;     // frames @ composition fps
  title: string;
  body: string;
  pos: React.CSSProperties;
  stacked?: boolean;
  maxWidth?: number;
};

export const FeatureCaptions: React.FC<{ items: CaptionItem[]; accentColor?: string }> = ({
  items,
  accentColor = "#34e095",
}) => {
  const frame = useCurrentFrame();
  const active = items.find((c) => frame >= c.from && frame <= c.to);
  if (!active) return null;

  const local = frame - active.from;
  const dur = active.to - active.from;
  const enter = interpolate(local, [0, 16], [0, 1], {
    extrapolateLeft: "clamp",
    extrapolateRight: "clamp",
    easing: Easing.bezier(0.22, 1, 0.36, 1),
  });
  const exit = interpolate(local, [dur - 14, dur], [1, 0], {
    extrapolateLeft: "clamp",
    extrapolateRight: "clamp",
  });
  const opacity = enter * exit;
  const yShift = (1 - enter) * 12 - (1 - exit) * 8;
  const isCenteredBottom = active.pos.left === "50%";
  const isRow = !active.stacked;

  return (
    <AbsoluteFill style={{ pointerEvents: "none", zIndex: 90 }}>
      <div
        style={{
          position: "absolute",
          ...active.pos,
          maxWidth: active.maxWidth ?? 1160,
          transform: `${isCenteredBottom ? "translateX(-50%) " : ""}translateY(${yShift.toFixed(1)}px)`,
          opacity,
          borderRadius: 18,
          overflow: "hidden",
          background: "rgba(5, 11, 16, 0.94)",
          backdropFilter: "blur(22px)",
          WebkitBackdropFilter: "blur(22px)",
          border: `1.5px solid rgba(52, 224, 149, 0.58)`,
          boxShadow: "0 20px 52px rgba(0, 0, 0, 0.78), 0 0 32px rgba(52, 224, 149, 0.18), inset 0 1px 0 rgba(255, 255, 255, 0.12)",
          padding: isRow ? "13px 26px 13px 28px" : "14px 24px 14px 26px",
          display: "flex",
          flexDirection: isRow ? "row" : "column",
          alignItems: isRow ? "center" : "flex-start",
          gap: isRow ? 18 : 6,
          fontFamily: "'Inter', sans-serif",
        }}
      >
        <div
          style={{
            position: "absolute",
            left: 0,
            top: 0,
            bottom: 0,
            width: 5,
            background: `linear-gradient(180deg, ${accentColor}, #38bdf8)`,
          }}
        />
        <div style={{ display: "inline-flex", alignItems: "center", gap: 11, flexShrink: 0 }}>
          <span
            style={{
              width: 10,
              height: 10,
              borderRadius: "50%",
              background: accentColor,
              boxShadow: `0 0 14px ${accentColor}`,
              flexShrink: 0,
            }}
          />
          <span
            style={{
              fontFamily: "'JetBrains Mono', monospace",
              fontSize: 18,
              fontWeight: 800,
              letterSpacing: "0.02em",
              color: "#6ee7b7",
              whiteSpace: "nowrap",
            }}
          >
            {active.title}
          </span>
        </div>
        {isRow && <span style={{ color: "rgba(255,255,255,0.28)", fontSize: 20, fontWeight: 300 }}>|</span>}
        <span
          style={{
            fontSize: 19.5,
            fontWeight: 600,
            color: "#f8fafc",
            lineHeight: 1.32,
            letterSpacing: "-0.01em",
            whiteSpace: isRow ? "nowrap" : "normal",
          }}
        >
          {active.body}
        </span>
      </div>
    </AbsoluteFill>
  );
};
