// Layout-scale CSS `zoom` inside 3D perspective (adapted from video-shotcraft/assets/lib/PageCam.tsx)
// Keeps text & SVG glyphs razor-sharp at 1.7x-2.0x push-ins (zero blurry GPU upscaling).
// Rule: keep `blur: 0` across every hero hold frame; add blur only on the final 10-15 frames of whip exits.
import React from "react";
import { AbsoluteFill, Easing, interpolate } from "remotion";

export type CamKey = {
  frame: number;
  cx: number;     // focal X in 1920x1080 design coordinates
  cy: number;     // focal Y in 1920x1080 design coordinates
  zoom: number;   // magnification (1.0 = full frame)
  rotX?: number;  // deg
  rotY?: number;  // deg
  rotZ?: number;  // deg
  persp?: number; // px (default 1400)
  blur?: number;  // motion blur px during fast whip transitions only
};

const lerp = (a: number, b: number, t: number) => a + (b - a) * t;

export const Camera3D: React.FC<{
  frame: number;
  keys: CamKey[];
  ease?: (t: number) => number;
  background?: string;
  children: React.ReactNode;
}> = ({
  frame,
  keys,
  ease = Easing.bezier(0.22, 1, 0.36, 1), // responsive ease-out (Emil Kowalski / Apple motion)
  background = "transparent",
  children,
}) => {
  let a = keys[0];
  let b = keys[keys.length - 1];
  for (let i = 0; i < keys.length - 1; i++) {
    if (frame >= keys[i].frame && frame <= keys[i + 1].frame) {
      a = keys[i];
      b = keys[i + 1];
      break;
    }
  }
  const t =
    a.frame === b.frame
      ? 1
      : interpolate(frame, [a.frame, b.frame], [0, 1], {
          extrapolateLeft: "clamp",
          extrapolateRight: "clamp",
          easing: ease,
        });

  const cx = lerp(a.cx, b.cx, t);
  const cy = lerp(a.cy, b.cy, t);
  const zoom = lerp(a.zoom, b.zoom, t);
  const rotX = lerp(a.rotX ?? 0, b.rotX ?? 0, t);
  const rotY = lerp(a.rotY ?? 0, b.rotY ?? 0, t);
  const rotZ = lerp(a.rotZ ?? 0, b.rotZ ?? 0, t);
  const persp = lerp(a.persp ?? 1400, b.persp ?? 1400, t);
  const blur = lerp(a.blur ?? 0, b.blur ?? 0, t);

  return (
    <AbsoluteFill style={{ overflow: "hidden", backgroundColor: background }}>
      <div
        style={{
          position: "absolute",
          inset: 0,
          perspective: `${persp * zoom}px`,
          perspectiveOrigin: "960px 540px",
        }}
      >
        <div
          style={{
            position: "absolute",
            width: 1920,
            height: 1080,
            zoom,
            transform: `translate(${960 / zoom - cx}px, ${540 / zoom - cy}px) rotateY(${rotY}deg) rotateX(${rotX}deg) rotateZ(${rotZ}deg)`,
            transformOrigin: `${cx}px ${cy}px`,
            transformStyle: "preserve-3d",
            filter: blur > 0.08 ? `blur(${blur.toFixed(2)}px)` : undefined,
            willChange: "transform",
          }}
        >
          {children}
        </div>
      </div>
    </AbsoluteFill>
  );
};
