<script setup lang="ts">
import { computed, onUnmounted, ref, watch } from 'vue'
import { useSlideContext } from '@slidev/client'

export interface HighlightBox {
  top: string
  left: string
  width: string
  height: string
}

export interface ComparisonPoint {
  id: string
  title: string
  wrong: string
  improved: string
  beforeBox: HighlightBox
  afterBox: HighlightBox
}

const props = withDefaults(
  defineProps<{
    plate?: 'ink' | 'chalk'
    journey?: boolean
    beforeSrc: string
    afterSrc: string
    beforeLabel?: string
    afterLabel?: string
    points: ComparisonPoint[]
    bonusSrc?: string
    bonusLabel?: string
  }>(),
  {
    plate: 'ink',
    beforeLabel: 'SAAT INI · PLAY STORE',
    afterLabel: 'USULAN · SIPABETA UI KIT',
    bonusSrc: '',
    bonusLabel: '',
  },
)

let slideCtx: ReturnType<typeof useSlideContext> | null = null
try {
  slideCtx = useSlideContext()
} catch {
  slideCtx = null
}

const asset = (url: string) => (url.startsWith('/assets/') ? import.meta.env.BASE_URL + url.slice(1) : url)
const mode = ref<'split' | 'morph'>('split')
const manualStep = ref<number | null>(null)
const morphPct = ref(52)
const playing = ref(false)

let rafId: number | null = null
let startTs = 0

function stopAuto() {
  playing.value = false
  if (rafId !== null) {
    cancelAnimationFrame(rafId)
    rafId = null
  }
}

function tick(ts: number) {
  if (!playing.value) return
  if (startTs === 0) startTs = ts
  const elapsed = (ts - startTs) / 1000
  const wave = 0.5 - 0.5 * Math.cos(elapsed * 1.2)
  morphPct.value = Math.round(8 + wave * 84)
  rafId = requestAnimationFrame(tick)
}

function togglePlay() {
  if (playing.value) {
    stopAuto()
    return
  }
  if (mode.value !== 'morph') mode.value = 'morph'
  playing.value = true
  startTs = 0
  rafId = requestAnimationFrame(tick)
}

watch(mode, (val) => {
  if (val === 'split') stopAuto()
})

if (slideCtx) {
  watch(slideCtx.$clicks, () => {
    manualStep.value = null
  })
}

onUnmounted(() => {
  stopAuto()
})

const totalPoints = computed(() => props.points.length)
const closingStep = computed(() => totalPoints.value + 1)

const effectiveStep = computed(() => {
  if (manualStep.value !== null) return manualStep.value
  const rc = slideCtx?.$renderContext?.value
  if (rc === 'print' || rc === 'overview') return closingStep.value
  const c = slideCtx?.$clicks?.value
  if (typeof c === 'number') return c
  return closingStep.value
})

const isZoomed = computed(
  () => mode.value === 'split' && effectiveStep.value >= 1 && effectiveStep.value <= totalPoints.value,
)

const activeIndex = computed(() => (isZoomed.value ? effectiveStep.value - 1 : -1))
const activePoint = computed(() => (activeIndex.value >= 0 ? props.points[activeIndex.value] : null))
const activeId = computed(() => activePoint.value?.id ?? null)

function goToStep(step: number) {
  const clamped = Math.max(0, Math.min(closingStep.value, step))
  manualStep.value = clamped
}

function selectPointByIndex(idx: number) {
  if (isZoomed.value && activeIndex.value === idx) {
    goToStep(closingStep.value)
    return
  }
  goToStep(idx + 1)
}

function prevStep() {
  if (effectiveStep.value <= 1) {
    goToStep(closingStep.value)
    return
  }
  if (effectiveStep.value >= closingStep.value) {
    goToStep(totalPoints.value)
    return
  }
  goToStep(effectiveStep.value - 1)
}

function nextStep() {
  if (effectiveStep.value === 0) {
    goToStep(1)
    return
  }
  if (effectiveStep.value >= closingStep.value) {
    goToStep(1)
    return
  }
  goToStep(effectiveStep.value + 1)
}

function parsePct(val: string): number {
  const n = Number.parseFloat(val)
  return Number.isFinite(n) ? n : 0
}

function zoomStyle(box: HighlightBox | null) {
  if (!box || mode.value === 'morph') {
    return { transform: 'translate(0%, 0%) scale(1)' }
  }
  const t = parsePct(box.top)
  const l = parsePct(box.left)
  const w = Math.max(parsePct(box.width), 1)
  const h = Math.max(parsePct(box.height), 1)
  const cx = l + w / 2
  const cy = t + h / 2
  const s = Math.min(2.35, Math.max(1.06, Math.min(96 / Math.max(w, 26), 62 / Math.max(h, 15))))
  const ox = Math.min(0, Math.max(100 - 100 * s, 50 - cx * s))
  const oy = Math.min(0, Math.max(100 - 100 * s, 50 - cy * s))
  return {
    transform: `translate(${ox.toFixed(2)}%, ${oy.toFixed(2)}%) scale(${s.toFixed(3)})`,
  }
}

const isInk = computed(() => props.plate === 'ink')

const boxStateClass = (id: string) => {
  if (activeId.value === null) return 'hl-box-idle'
  return activeId.value === id ? 'hl-box-active' : 'hl-box-dim'
}
</script>

<template>
  <div class="morph-root" :class="[isInk ? 'is-ink' : 'is-chalk', { 'is-zoomed': isZoomed }]">
    <span v-for="n in points.length + 1" :key="'ck-' + n" v-click="n" class="sr-only-click" aria-hidden="true" />

    <div class="ctrl-bar" @click.stop>
      <div class="mode-tabs">
        <button
          type="button"
          class="ctrl-btn"
          :class="{ active: mode === 'split' }"
          @click="mode = 'split'"
        >
          Side-by-Side
        </button>
        <button
          type="button"
          class="ctrl-btn"
          :class="{ active: mode === 'morph' }"
          @click="mode = 'morph'"
        >
          Morph Slider
        </button>
      </div>

      <div class="ctrl-right">
        <template v-if="mode === 'morph'">
          <button
            type="button"
            class="ctrl-btn play-btn"
            :class="{ active: playing }"
            @click="togglePlay"
          >
            {{ playing ? 'Pause' : 'Auto-Morph' }}
          </button>
          <input
            v-model.number="morphPct"
            type="range"
            min="0"
            max="100"
            step="1"
            class="morph-slider"
            aria-label="Geser perbandingan sebelum dan sesudah"
            @input="stopAuto"
          />
          <span class="morph-pct">{{ morphPct }}%</span>
        </template>

        <template v-else>
          <button
            type="button"
            class="ctrl-btn step-arrow"
            aria-label="Titik sebelumnya"
            @click="prevStep"
          >
            ‹
          </button>
          <span class="step-readout">
            {{ isZoomed ? `${activePoint?.id} / ${String(points.length).padStart(2, '0')}` : `ALL (${points.length})` }}
          </span>
          <button
            type="button"
            class="ctrl-btn step-arrow"
            aria-label="Titik berikutnya"
            @click="nextStep"
          >
            ›
          </button>
          <button
            v-if="isZoomed"
            type="button"
            class="ctrl-btn reset-btn"
            @click="goToStep(closingStep)"
          >
            Tutup Zoom
          </button>
          <button
            v-else
            type="button"
            class="ctrl-btn play-btn"
            @click="goToStep(1)"
          >
            Bedah Zoom →
          </button>
        </template>
      </div>
    </div>

    <div class="morph-grid">
      <div class="stage-col">
        <div v-if="mode === 'split'" class="split-stage">
          <div class="phone-pane">
            <div class="pane-head pane-before">
              <span>{{ beforeLabel }}</span>
              <span class="pane-tag">{{ isZoomed ? `ZOOM ${activePoint?.id}` : 'SEBELUM' }}</span>
            </div>
            <div class="phone-wrap phone-wrap-before">
              <div class="phone-zoom-layer" :style="zoomStyle(activePoint ? activePoint.beforeBox : null)">
                <img :src="asset(beforeSrc)" :alt="beforeLabel" class="phone-img" />
                <button
                  v-for="(pt, idx) in points"
                  :key="'b-' + pt.id"
                  type="button"
                  class="hl-box hl-before"
                  :class="boxStateClass(pt.id)"
                  :style="pt.beforeBox"
                  :aria-label="`Masalah ${pt.id}: ${pt.title}`"
                  @click.stop="selectPointByIndex(idx)"
                >
                  <span class="hl-pin hl-pin-before">{{ pt.id }}</span>
                </button>
              </div>
            </div>
          </div>

          <div class="morph-arrow" aria-hidden="true">
            <span class="morph-arrow-glyph">→</span>
          </div>

          <div class="phone-pane">
            <div class="pane-head pane-after">
              <span>{{ afterLabel }}</span>
              <span class="pane-tag">{{ isZoomed ? `ZOOM ${activePoint?.id}` : 'SESUDAH' }}</span>
            </div>
            <div class="phone-wrap phone-wrap-after">
              <div class="phone-zoom-layer" :style="zoomStyle(activePoint ? activePoint.afterBox : null)">
                <img :src="asset(afterSrc)" :alt="afterLabel" class="phone-img" />
                <button
                  v-for="(pt, idx) in points"
                  :key="'a-' + pt.id"
                  type="button"
                  class="hl-box hl-after"
                  :class="boxStateClass(pt.id)"
                  :style="pt.afterBox"
                  :aria-label="`Perbaikan ${pt.id}: ${pt.title}`"
                  @click.stop="selectPointByIndex(idx)"
                >
                  <span class="hl-pin hl-pin-after">{{ pt.id }}</span>
                </button>
              </div>
            </div>
          </div>
        </div>

        <div v-else class="slider-stage">
          <div class="pane-head pane-slider-head">
            <span class="slider-lbl-before">◀ {{ beforeLabel }}</span>
            <span class="slider-lbl-after">{{ afterLabel }} ▶</span>
          </div>
          <div class="slider-viewport" :style="{ '--morph': `${morphPct}%` }">
            <img :src="asset(afterSrc)" :alt="afterLabel" class="slider-img-base" />
            <div class="slider-before-clip">
              <img :src="asset(beforeSrc)" :alt="beforeLabel" class="slider-img-before" />
            </div>
            <div class="slider-curtain-line">
              <span class="slider-handle">⇄</span>
            </div>
            <template v-for="pt in points" :key="'m-' + pt.id">
              <div
                v-if="activeId === null || activeId === pt.id"
                class="hl-box hl-after slider-hl"
                :class="boxStateClass(pt.id)"
                :style="pt.afterBox"
              >
                <span class="hl-pin hl-pin-after">{{ pt.id }}</span>
              </div>
            </template>
          </div>
        </div>
      </div>

      <div class="points-col" @click.stop>
        <div v-if="isZoomed && activePoint" class="spotlight-card">
          <div class="spotlight-top">
            <span class="spotlight-kicker">
              TITIK {{ activePoint.id }} / {{ String(points.length).padStart(2, '0') }} · ZOOM
            </span>
            <div class="step-pills">
              <button
                v-for="(pt, idx) in points"
                :key="'pill-' + pt.id"
                type="button"
                class="step-pill"
                :class="{ active: idx === activeIndex }"
                @click="goToStep(idx + 1)"
              >
                {{ pt.id }}
              </button>
            </div>
          </div>

          <div class="spotlight-title">{{ activePoint.title }}</div>

          <div class="spotlight-block spot-wrong">
            <div class="spot-label spot-label-bad">{{ journey ? 'SEBELUM' : '✕ MASALAH SAAT INI' }}</div>
            <div class="spot-copy">{{ activePoint.wrong }}</div>
          </div>

          <div class="spotlight-block spot-good">
            <div class="spot-label spot-label-good">{{ journey ? 'SESUDAH' : '✓ PERBAIKAN USULAN' }}</div>
            <div class="spot-copy spot-copy-good">{{ activePoint.improved }}</div>
          </div>

          <div class="spotlight-actions">
            <button type="button" class="ctrl-btn" @click="prevStep">← Sebelumnya</button>
            <button type="button" class="ctrl-btn active" @click="nextStep">
              {{ activeIndex < points.length - 1 ? `Berikutnya (${points[activeIndex + 1].id}) →` : 'Tutup & Lihat Semua ✓' }}
            </button>
          </div>
        </div>

        <template v-else>
          <button
            v-for="(pt, idx) in points"
            :key="'c-' + pt.id"
            type="button"
            class="point-card"
            @click="selectPointByIndex(idx)"
          >
            <div class="point-head">
              <span class="point-id">{{ pt.id }}</span>
              <span class="point-title">{{ pt.title }}</span>
              <span class="point-zoom-hint">ZOOM →</span>
            </div>
            <div class="point-row point-wrong">
              <span class="row-mark mark-wrong">{{ journey ? '1' : '✕' }}</span>
              <span class="row-copy">{{ pt.wrong }}</span>
            </div>
            <div class="point-row point-improved">
              <span class="row-mark mark-good">{{ journey ? '2' : '✓' }}</span>
              <span class="row-copy">{{ pt.improved }}</span>
            </div>
          </button>

          <button
            v-if="effectiveStep === 0"
            type="button"
            class="start-cta"
            @click="goToStep(1)"
          >
            Mulai Bedah Zoom (01 → {{ String(points.length).padStart(2, '0') }}) →
          </button>

          <div v-if="bonusSrc" class="bonus-strip">
            <div class="bonus-thumb-wrap">
              <img :src="asset(bonusSrc)" :alt="bonusLabel || 'Pratinjau tambahan'" class="bonus-thumb" />
            </div>
            <div class="bonus-copy">
              <div class="bonus-kicker">{{ bonusLabel || 'LAYAR PENDUKUNG' }}</div>
              <div class="bonus-desc">
                Tanda terima SPPT ber-QR &amp; NTPD tercatat otomatis—warga unduh mandiri, petugas lapangan verifikasi instan.
              </div>
            </div>
          </div>
        </template>
      </div>
    </div>
  </div>
</template>

<style scoped>
.sr-only-click {
  position: absolute;
  width: 1px;
  height: 1px;
  overflow: hidden;
  opacity: 0;
  pointer-events: none;
}

.morph-root {
  display: flex;
  flex-direction: column;
  gap: 8px;
  width: 100%;
  --m-text: #F1F3F9;
  --m-mute: #9BA5C9;
  --m-border: rgba(241, 243, 249, 0.22);
  --m-card-bg: rgba(255, 255, 255, 0.045);
  --m-card-active: rgba(61, 224, 242, 0.12);
  --m-bad: #FF6B6E;
  --m-bad-bg: rgba(255, 90, 95, 0.14);
  --m-good: #3DE0F2;
  --m-good-bg: rgba(61, 224, 242, 0.14);
  --m-accent: #3DE0F2;
  --m-accent-ink: #060B2E;
}

.morph-root.is-chalk {
  --m-text: #060B2E;
  --m-mute: #454D6E;
  --m-border: rgba(6, 11, 46, 0.18);
  --m-card-bg: #FFFFFF;
  --m-card-active: #EBFBF5;
  --m-bad: #D9383E;
  --m-bad-bg: rgba(217, 56, 62, 0.11);
  --m-good: #0F766E;
  --m-good-bg: rgba(15, 118, 110, 0.13);
  --m-accent: #0F766E;
  --m-accent-ink: #FFFFFF;
}

.ctrl-bar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 10px;
  padding-bottom: 6px;
  border-bottom: 1px solid var(--m-border);
}

.mode-tabs,
.ctrl-right {
  display: flex;
  align-items: center;
  gap: 6px;
}

.ctrl-btn {
  appearance: none;
  background: transparent;
  border: 1px solid var(--m-border);
  color: var(--m-mute);
  font-family: var(--font-mono);
  font-size: 8px;
  font-weight: 600;
  letter-spacing: 0.1em;
  text-transform: uppercase;
  padding: 4px 8px;
  line-height: 1.1;
  cursor: pointer;
}

.ctrl-btn.active {
  background: var(--m-accent);
  border-color: var(--m-accent);
  color: var(--m-accent-ink);
}

.play-btn {
  color: var(--m-text);
}

.reset-btn {
  color: var(--m-good);
  border-color: var(--m-good);
}

.step-arrow {
  padding: 3px 7px;
  font-size: 11px;
  line-height: 1;
  color: var(--m-text);
}

.step-readout {
  font-family: var(--font-mono);
  font-size: 8px;
  font-weight: 700;
  letter-spacing: 0.08em;
  color: var(--m-text);
  min-width: 44px;
  text-align: center;
  font-variant-numeric: tabular-nums;
}

.morph-slider {
  width: 96px;
  accent-color: var(--m-accent);
  cursor: pointer;
}

.morph-pct {
  font-family: var(--font-mono);
  font-size: 8.5px;
  color: var(--m-text);
  min-width: 28px;
  text-align: right;
  font-variant-numeric: tabular-nums;
}

.morph-grid {
  display: grid;
  grid-template-columns: 52% 48%;
  gap: 14px;
  align-items: start;
}

.stage-col {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.split-stage {
  display: flex;
  align-items: flex-end;
  justify-content: center;
  gap: 8px;
  width: 100%;
}

.phone-pane {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.pane-head {
  width: 100%;
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 6px;
  font-family: var(--font-mono);
  font-size: 7px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  font-weight: 600;
  line-height: 1.1;
}

.pane-before {
  color: var(--m-bad);
}

.pane-after {
  color: var(--m-good);
}

.pane-tag {
  opacity: 0.78;
}

/* Shrink-wrap strictly to the natural phone aspect ratio so % overlays never drift */
.phone-wrap {
  position: relative;
  display: inline-block;
  height: 294px;
  background: #FFFFFF;
  overflow: hidden;
}

.phone-wrap-before {
  border: 1.5px solid var(--m-bad);
}

.phone-wrap-after {
  border: 1.5px solid var(--m-good);
}

.phone-zoom-layer {
  position: relative;
  display: inline-block;
  height: 100%;
  transform-origin: 0 0;
  transition: transform 0.65s cubic-bezier(0.22, 1, 0.36, 1);
  will-change: transform;
}

@media (prefers-reduced-motion: reduce) {
  .phone-zoom-layer {
    transition: none;
  }
}

.phone-img {
  display: block;
  height: 100%;
  width: auto;
  max-width: none;
}

.morph-arrow {
  display: flex;
  align-items: center;
  justify-content: center;
  align-self: center;
  width: 24px;
  height: 24px;
  margin-top: 14px;
  border: 1px solid var(--m-accent);
  color: var(--m-accent);
  font-family: var(--font-mono);
  font-size: 13px;
  font-weight: 700;
  flex-shrink: 0;
}

/* Highlight boxes */
.hl-box {
  position: absolute;
  display: block;
  padding: 0;
  margin: 0;
  background: transparent;
  cursor: pointer;
  transition: opacity 0.28s ease, border-width 0.15s ease;
}

.hl-before {
  border: 1.5px solid var(--m-bad);
  background: var(--m-bad-bg);
}

.hl-after {
  border: 1.5px solid var(--m-good);
  background: var(--m-good-bg);
}

.hl-box-idle {
  animation: boxPulse 2.8s ease-in-out infinite;
}

.hl-box-active {
  opacity: 1;
  border-width: 2px;
  background: transparent;
  z-index: 6;
}

.hl-box-dim {
  opacity: 0.08;
}

.hl-pin {
  position: absolute;
  top: -1px;
  left: -1px;
  padding: 1px 3px;
  font-family: var(--font-mono);
  font-size: 6.5px;
  font-weight: 700;
  line-height: 1.05;
  letter-spacing: 0.04em;
}

.hl-pin-before {
  background: var(--m-bad);
  color: #FFFFFF;
}

.hl-pin-after {
  background: var(--m-good);
  color: var(--m-accent-ink);
}

@keyframes boxPulse {
  0%, 100% { opacity: 0.96; }
  50% { opacity: 0.62; }
}

/* Morph slider mode */
.slider-stage {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 5px;
  width: 100%;
}

.pane-slider-head {
  width: 260px;
}

.slider-lbl-before {
  color: var(--m-bad);
}

.slider-lbl-after {
  color: var(--m-good);
}

.slider-viewport {
  position: relative;
  display: inline-block;
  height: 294px;
  border: 1.5px solid var(--m-accent);
  background: #FFFFFF;
  overflow: hidden;
}

.slider-img-base {
  display: block;
  height: 100%;
  width: auto;
}

.slider-before-clip {
  position: absolute;
  inset: 0;
  clip-path: inset(0 calc(100% - var(--morph)) 0 0);
  pointer-events: none;
}

.slider-img-before {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: cover;
  object-position: top center;
}

.slider-curtain-line {
  position: absolute;
  top: 0;
  bottom: 0;
  left: var(--morph);
  width: 2px;
  background: var(--m-accent);
  pointer-events: none;
  z-index: 8;
}

.slider-handle {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  padding: 2px 5px;
  background: var(--m-accent);
  color: var(--m-accent-ink);
  font-family: var(--font-mono);
  font-size: 9px;
  font-weight: 700;
  line-height: 1;
}

.slider-hl {
  pointer-events: none;
}

/* Right point cards */
.points-col {
  display: flex;
  flex-direction: column;
  gap: 6px;
}

.point-card {
  appearance: none;
  text-align: left;
  width: 100%;
  background: var(--m-card-bg);
  border: 1px solid var(--m-border);
  padding: 6.5px 8.5px;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  gap: 2.5px;
  transition: border-color 0.2s ease, background 0.2s ease;
}

.point-card:hover {
  border-color: var(--m-accent);
  background: var(--m-card-active);
}

.point-head {
  display: flex;
  align-items: center;
  gap: 6px;
  margin-bottom: 1px;
}

.point-id {
  font-family: var(--font-mono);
  font-size: 7.5px;
  font-weight: 700;
  padding: 1px 4px;
  background: var(--m-accent);
  color: var(--m-accent-ink);
  line-height: 1.1;
}

.point-title {
  font-size: 10.5px;
  font-weight: 700;
  color: var(--m-text);
  line-height: 1.18;
  flex: 1;
}

.point-zoom-hint {
  font-family: var(--font-mono);
  font-size: 6.5px;
  letter-spacing: 0.08em;
  color: var(--m-good);
  opacity: 0.72;
}

.point-row {
  display: grid;
  grid-template-columns: 11px 1fr;
  gap: 5px;
  align-items: start;
  font-size: 8.8px;
  line-height: 1.28;
}

.row-mark {
  font-family: var(--font-mono);
  font-weight: 700;
  font-size: 8.5px;
  line-height: 1.25;
}

.mark-wrong {
  color: var(--m-bad);
}

.mark-good {
  color: var(--m-good);
}

.point-wrong .row-copy {
  color: var(--m-mute);
}

.point-improved .row-copy {
  color: var(--m-text);
}

.start-cta {
  appearance: none;
  width: 100%;
  background: var(--m-accent);
  color: var(--m-accent-ink);
  border: 1px solid var(--m-accent);
  font-family: var(--font-mono);
  font-size: 8.5px;
  font-weight: 700;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  padding: 7px 10px;
  cursor: pointer;
  text-align: center;
}

/* Expanded spotlight card during zoom */
.spotlight-card {
  display: flex;
  flex-direction: column;
  gap: 10px;
  background: var(--m-card-bg);
  border: 1.5px solid var(--m-accent);
  padding: 12px 14px;
}

.spotlight-top {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  padding-bottom: 6px;
  border-bottom: 1px solid var(--m-border);
}

.spotlight-kicker {
  font-family: var(--font-mono);
  font-size: 8px;
  font-weight: 700;
  letter-spacing: 0.1em;
  color: var(--m-good);
}

.step-pills {
  display: flex;
  gap: 4px;
}

.step-pill {
  appearance: none;
  background: transparent;
  border: 1px solid var(--m-border);
  color: var(--m-mute);
  font-family: var(--font-mono);
  font-size: 7.5px;
  font-weight: 700;
  padding: 2px 5px;
  line-height: 1.1;
  cursor: pointer;
}

.step-pill.active {
  background: var(--m-accent);
  border-color: var(--m-accent);
  color: var(--m-accent-ink);
}

.spotlight-title {
  font-family: var(--font-display);
  font-size: 20px;
  font-weight: 700;
  line-height: 1.12;
  letter-spacing: -0.03em;
  color: var(--m-text);
}

.spotlight-block {
  padding: 8px 10px;
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.spot-wrong {
  border-left: 3px solid var(--m-bad);
  background: var(--m-bad-bg);
}

.spot-good {
  border-left: 3px solid var(--m-good);
  background: var(--m-good-bg);
}

.spot-label {
  font-family: var(--font-mono);
  font-size: 7.5px;
  font-weight: 700;
  letter-spacing: 0.1em;
}

.spot-label-bad {
  color: var(--m-bad);
}

.spot-label-good {
  color: var(--m-good);
}

.spot-copy {
  font-size: 11px;
  line-height: 1.4;
  color: var(--m-mute);
}

.spot-copy-good {
  color: var(--m-text);
  font-weight: 500;
}

.spotlight-actions {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 8px;
  padding-top: 6px;
  border-top: 1px solid var(--m-border);
}

/* Bonus receipt thumbnail strip (Slide 08) */
.bonus-strip {
  display: flex;
  align-items: center;
  gap: 10px;
  border: 1px solid var(--m-good);
  background: var(--m-good-bg);
  padding: 6px 8px;
  margin-top: 2px;
}

.bonus-thumb-wrap {
  height: 76px;
  background: #FFFFFF;
  border: 1px solid var(--m-good);
  overflow: hidden;
  flex-shrink: 0;
}

.bonus-thumb {
  display: block;
  height: 100%;
  width: auto;
}

.bonus-copy {
  display: flex;
  flex-direction: column;
  gap: 3px;
}

.bonus-kicker {
  font-family: var(--font-mono);
  font-size: 7.5px;
  font-weight: 700;
  letter-spacing: 0.1em;
  color: var(--m-good);
  line-height: 1.2;
}

.bonus-desc {
  font-size: 8.8px;
  line-height: 1.3;
  color: var(--m-text);
}
</style>
