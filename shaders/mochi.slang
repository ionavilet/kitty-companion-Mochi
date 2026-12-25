#language slang 2026
import kitty_custom_shader_types;

float softShape(float dist) {
    return 1.0 - smoothstep(-0.52, 0.52, dist);
}

float sleepZ(float2 pos, float phase) {
    float2 z = (pos - float2(16.0 + 9.0 * phase, -15.0 - 17.0 * phase)) / (0.8 + 0.35 * phase);
    float ends = abs(abs(z.y) - 2.2) - 0.5;
    float diagonal = abs(z.x + 0.8 * z.y) - 0.55;
    float letter = max(min(ends, diagonal), max(abs(z.x) - 2.4, abs(z.y) - 2.7));
    return softShape(letter) * smoothstep(0.0, 0.18, phase) * (1.0 - smoothstep(0.65, 1.0, phase));
}

float waitingDot(float2 pos, float phase) {
    float bounce = sin(phase * 3.14159265);
    float2 center = float2(0.0, -4.5 * bounce);
    return (0.30 + 0.62 * bounce) * softShape(length(pos - center) - (1.1 + 0.35 * bounce));
}

public float4 fragment_main(float4 color, KittyTextures t, KittyCustomShaderData d) {
    if (d.active_window_alternate_screen > 0.5) return color;

    float2 res = float2(d.viewport_size_pixels);
    float compact = t.a.Sample(float2(0.875, 0.0)).b;
    float scale = lerp(1.6, 0.96, compact);
    float margin = lerp(36.0, 22.0, compact);
    float2 center = float2(res.x - margin - 20.0 * scale, margin + 22.0 * scale);
    float2 p = (t.pos * res - center) / scale;
    p.y = -p.y;
    if (abs(p.x) > 29.0 || p.y < -40.0 || p.y > 25.0) return color;

    float seconds = d.wrapped_time(120);
    float time = seconds * 0.104719755;
    float running = d.active_window_command_running;
    float age = d.active_window_command_state_age;
    float sinceInput = t.animation_progress * 12.0;
    float3 rest = t.a.Sample(float2(0.5, 0.0)).rgb;
    float wakeProgress = 1.0 - rest.g;
    float awake = step(1.0, wakeProgress);
    float wakeStretch = rest.b * smoothstep(0.05, 0.32, wakeProgress)
        * (1.0 - smoothstep(0.48, 0.94, wakeProgress));
    float thinking = awake * running * smoothstep(0.28, 0.52, age);
    float longWait = thinking * smoothstep(5.0, 5.6, age);
    float waitPhase = frac(max(0.0, age - 5.0) / 1.8);
    float waitSway = sin(waitPhase * 6.2831853);
    float waitTap = pow(max(0.0, waitSway * sign(p.x)), 3.0);
    float2 reaction = t.a.Sample(float2(0.0)).rg;
    int outcome = int(round(reaction.x * 3.0 * (1.0 - running)));
    float progress = reaction.y;
    float gesture = awake * smoothstep(0.0, 0.15, progress) * (1.0 - smoothstep(0.58, 1.0, progress));
    float happy = outcome == 1 ? gesture : 0.0;
    float worried = outcome == 2 ? gesture : 0.0;
    float startled = outcome == 3 ? gesture : 0.0;
    float typing = awake * d.mouse_pointer_hidden * (1.0 - running)
        * (1.0 - smoothstep(0.675, 1.5, sinceInput)) * (1.0 - max(happy, max(worried, startled)));

    float idleAge = age < 0.0 ? sinceInput : min(sinceInput, age);
    float idle = awake * (1.0 - running) * smoothstep(1.5, 2.0, idleAge);
    float sleepy = max(rest.r, rest.b * (1.0 - smoothstep(0.08, 0.65, wakeProgress)));
    float blinkPhase = frac(seconds * 0.25);
    float blink = idle * smoothstep(0.45, 0.47, blinkPhase)
        * (1.0 - smoothstep(0.48, 0.51, blinkPhase));

    float2 badgePos = p;
    float jump = happy * (4.0 + 3.0 * sin(progress * 6.2831853));
    p.y += lerp(1.1, 0.4, max(thinking, sleepy)) * sin(time * 20.0)
        + jump + 2.8 * wakeStretch - 1.5 * worried;
    p.x += 0.65 * sin(time * 15.0) + startled * 1.8 * sin(progress * 31.4159265);
    float tilt = 0.14 * thinking - 0.18 * worried;
    p = float2(p.x * cos(tilt) - p.y * sin(tilt), p.x * sin(tilt) + p.y * cos(tilt));
    float2 keyboardPos = p;
    p.x += longWait * 0.16 * waitSway * (p.y - 8.0);
    p.y += longWait * 0.9 * abs(waitSway);
    float breath = 0.5 + 0.5 * sin(time * 18.0);
    p.x /= 1.0 + sleepy * (0.025 + 0.025 * breath);
    p.y = 10.0 + (p.y - 10.0) / (1.0 - sleepy * (0.17 + 0.05 * breath));
    float2 q = float2(abs(p.x), p.y);
    float head = length(p + float2(0.0, 4.0)) - 14.0;
    float hem = 17.5 + 1.25*cos(p.x*0.45 + time*23.0);
    float body = max(q.x-14.0, max(-p.y-4.0, p.y-hem));
    float dist = min(head, body);
    float3 ink = float3(0.16,0.13,0.26);
    float3 rgb = lerp(float3(1.0,0.98,1.0), float3(0.76,0.72,0.99), smoothstep(-10.0,14.0,p.y));
    float cheek = length((q-float2(8.5,0.5))*float2(0.78,1.35));
    rgb = lerp(rgb,float3(1.0,0.49,0.64),0.7*(1.0-smoothstep(1.0,3.1,cheek)));
    float glance = longWait * (0.75 + 0.5 * waitSway);
    float2 eye = q - float2(5.0 + sign(p.x) * glance, -3.2 + 1.05 * thinking - 1.4 * longWait);
    float eyeSquint = 0.62 * thinking + 0.2 * worried - 0.35 * longWait;
    float openEye = length(eye * float2(1.18, 0.92 + eyeSquint)) - 2.05 - 0.25 * startled;
    float happyEye = max(abs(length(eye - float2(0.0, 1.2)) - 1.8) - 0.52, eye.y - 0.1);
    float closedEye = max(abs(eye.x) - 1.95, abs(eye.y - 0.48 + 0.19 * eye.x * eye.x) - 0.43);
    float closed = max(max(blink, rest.r), rest.b * (1.0 - smoothstep(0.32, 0.73, wakeProgress)));
    rgb = lerp(rgb, ink, softShape(lerp(lerp(openEye, happyEye, happy), closedEye, closed)));
    rgb = lerp(rgb, float3(1.0), (1.0 - max(closed, max(happy, 0.65 * thinking)))
        * softShape(length(eye + float2(0.4, 0.8)) - 0.62));
    float smile = max(abs(length(p-float2(0.0,-1.3))-1.95)-0.51,-p.y-0.9);
    float frown = max(abs(length(p - float2(0.0, 2.5)) - 2.0) - 0.45, p.y - 0.95);
    float ponder = length((p - float2(0.6, 0.65)) * float2(0.64, 1.5)) - 0.95;
    float gasp = length((p - float2(0.0, 0.65)) * float2(1.16, 0.88)) - 1.4;
    float grin = max(length((p - float2(0.0, 0.2)) * float2(0.75, 1.0)) - 2.5, -p.y);
    float mouth = lerp(lerp(smile, ponder, thinking), grin, happy);
    mouth = lerp(lerp(mouth, frown, worried), gasp, startled);
    mouth = lerp(mouth, length(p - float2(0.0, 1.4)) - (0.8 + 0.35 * breath), sleepy);
    float yawn = length((p - float2(0.0, 1.4)) * float2(1.24, 0.84)) - 2.1;
    mouth = lerp(mouth, yawn, wakeStretch);
    rgb = lerp(rgb, ink, softShape(mouth));
    // Charcoal keyboard with a cyan rim and two rows of keycaps.
    float tap = sin(time*96.0)*sign(p.x);
    float keyX = abs(keyboardPos.x);
    float2 b = abs(keyboardPos - float2(0.0, 10.8)) - float2(14.0, 2.45);
    float board = length(max(b,float2(0.0)))+min(max(b.x,b.y),0.0)-1.8;
    float3 cyan = float3(0.39,0.82,0.87);
    rgb = lerp(rgb,cyan,softShape(board));
    rgb = lerp(rgb,ink,softShape(board+0.85));
    float2 k = float2(abs(keyX - 4.0 * floor(keyX / 4.0 + 0.5)), abs(abs(keyboardPos.y - 10.8) - 1.35));
    float keys = softShape(max(k.x - 1.32, k.y - 0.78)) * softShape(keyX - 13.6);
    float scan = 12.0 * sin(age * 4.0);
    float waitKey = pow(max(0.0, waitSway * sign(keyboardPos.x)), 3.0);
    float lit = typing * (0.5 + 0.5 * tap) * softShape(abs(keyX - 8.0) - 1.8)
        + 0.65 * thinking * (1.0 - longWait) * softShape(abs(keyboardPos.x - scan) - 2.8)
        + longWait * waitKey * softShape(abs(keyX - 8.0) - 1.8);
    rgb = lerp(rgb,lerp(float3(0.49,0.52,0.67),cyan,lit),keys);
    dist = min(dist,board);
    float pawX = 8.0 + 5.4 * happy + 2.8 * startled + 3.6 * wakeStretch;
    float pawY = 6.2 + typing * (0.85 + 1.15 * tap) - 9.0 * happy - 3.5 * startled - 5.0 * wakeStretch;
    float ponderingPaw = thinking * step(0.0, p.x);
    float2 pawPos = lerp(float2(pawX, pawY), float2(4.8, 2.4), ponderingPaw);
    pawPos = lerp(pawPos, float2(8.0, 5.5 + 4.0 * waitTap), longWait);
    pawPos = lerp(pawPos, float2(5.8, 9.1), sleepy);
    float paw = length(q - pawPos) - 3.0;
    rgb = lerp(rgb,float3(0.61,0.54,0.85),softShape(paw-0.75));
    rgb = lerp(rgb,float3(1.0,0.98,1.0),softShape(paw));
    float a = 0.95*softShape(min(dist,paw-0.75));
    float4 companion = float4(rgb*a,a) + color*(1.0-a);

    float2 sparkPos = float2(abs(badgePos.x), badgePos.y);
    sparkPos -= float2(17.0 + 5.0 * progress, -18.0 - 12.0 * progress);
    float spark = min(max(abs(sparkPos.x) * 2.4, abs(sparkPos.y)),
        max(abs(sparkPos.x), abs(sparkPos.y) * 2.4)) - 2.8;
    float sparkAlpha = happy * softShape(spark);
    float3 gold = float3(1.0, 0.73, 0.28);
    companion = float4(gold * sparkAlpha, sparkAlpha) + companion * (1.0 - sparkAlpha);

    float2 waitPos = badgePos - float2(7.0, -23.0);
    float waitDots = max(waitingDot(waitPos, waitPhase),
        max(waitingDot(waitPos - float2(5.5, 0.0), frac(waitPhase + 0.67)),
            waitingDot(waitPos - float2(11.0, 0.0), frac(waitPhase + 0.33))));
    float waitAlpha = longWait * waitDots;
    companion = float4(cyan * waitAlpha, waitAlpha) + companion * (1.0 - waitAlpha);

    float phase = frac(seconds * 0.4);
    float sleepLetters = max(rest.r, rest.b * (1.0 - smoothstep(0.0, 0.25, wakeProgress)));
    float sleepAlpha = sleepLetters * max(sleepZ(badgePos, phase), 0.65 * sleepZ(badgePos, frac(phase + 0.5)));
    float3 lavender = float3(0.77, 0.69, 1.0);
    return float4(lavender * sleepAlpha, sleepAlpha) + companion * (1.0 - sleepAlpha);
}
