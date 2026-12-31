<script setup lang="ts">
import { computed, onUnmounted, ref, watch } from 'vue'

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

const asset = (url: string) => url.startsWith("/assets/") ? import.meta.env.BASE_URL + url.slice(1) : url
const mode = ref<'split' | 'morph'>('split')
const activeId = ref<string | null>(null)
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
  // Smooth cosine oscillation between 8% and 92% over ~5.2s cycle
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

onUnmounted(() => {
  stopAuto()
})

function selectPoint(id: string) {
  activeId.value = activeId.value === id ? null : id
}

const isInk = computed(() => props.plate === 'ink')

const boxStateClass = (id: string) => {
  if (activeId.value === null) return 'hl-box-idle'
  return activeId.value === id ? 'hl-box-active' : 'hl-box-dim'
}
</script>

<template>
  <div class="morph-root" :class="isInk ? 'is-ink' : 'is-chalk'">
    <div class="ctrl-bar">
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
        <button
          v-if="activeId !== null"
          type="button"
          class="ctrl-btn reset-btn"
          @click="activeId = null"
        >
          Semua ({{ points.length }})
        </button>
        <span v-else class="hint-text">Pilih nomor untuk melihat detail</span>
      </div>
    </div>

    <div class="morph-grid">
      <div class="stage-col">
        <div v-if="mode === 'split'" class="split-stage">
          <div class="phone-pane">
            <div class="pane-head pane-before">
              <span>{{ beforeLabel }}</span>
              <span class="pane-tag">SEBELUM</span>
            </div>
            <div class="phone-wrap phone-wrap-before">
              <img :src="asset(beforeSrc)" :alt="beforeLabel" class="phone-img" />
              <button
                v-for="pt in points"
                :key="'b-' + pt.id"
                type="button"
                class="hl-box hl-before"
                :class="boxStateClass(pt.id)"
                :style="pt.beforeBox"
                :aria-label="`Masalah ${pt.id}: ${pt.title}`"
                @click="selectPoint(pt.id)"
              >
                <span class="hl-pin hl-pin-before">{{ pt.id }}</span>
              </button>
            </div>
          </div>

          <div class="morph-arrow" aria-hidden="true">
            <span class="morph-arrow-glyph">→</span>
          </div>

          <div class="phone-pane">
            <div class="pane-head pane-after">
              <span>{{ afterLabel }}</span>
              <span class="pane-tag">SESUDAH</span>
            </div>
            <div class="phone-wrap phone-wrap-after">
              <img :src="asset(afterSrc)" :alt="afterLabel" class="phone-img" />
              <button
                v-for="pt in points"
                :key="'a-' + pt.id"
                type="button"
                class="hl-box hl-after"
                :class="boxStateClass(pt.id)"
                :style="pt.afterBox"
                :aria-label="`Perbaikan ${pt.id}: ${pt.title}`"
                @click="selectPoint(pt.id)"
              >
                <span class="hl-pin hl-pin-after">{{ pt.id }}</span>
              </button>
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

      <div class="points-col">
        <button
          v-for="pt in points"
          :key="'c-' + pt.id"
          type="button"
          class="point-card"
          :class="{
            active: activeId === pt.id,
            dimmed: activeId !== null && activeId !== pt.id,
          }"
          @click="selectPoint(pt.id)"
        >
          <div class="point-head">
            <span class="point-id">{{ pt.id }}</span>
            <span class="point-title">{{ pt.title }}</span>
          </div>
          <div class="point-row point-wrong">
            <span class="row-mark mark-wrong">{{ journey ? "1" : "✕" }}</span>
            <span class="row-copy">{{ pt.wrong }}</span>
          </div>
          <div class="point-row point-improved">
            <span class="row-mark mark-good">{{ journey ? "2" : "✓" }}</span>
            <span class="row-copy">{{ pt.improved }}</span>
          </div>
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
      </div>
    </div>
  </div>
</template>

<style scoped>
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

.hint-text {
  font-family: var(--font-mono);
  font-size: 7.5px;
  letter-spacing: 0.08em;
  text-transform: uppercase;
  color: var(--m-mute);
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
  opacity: 0.72;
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
  transition: opacity 0.2s ease, border-width 0.15s ease;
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
  border-width: 2.5px;
  z-index: 6;
}

.hl-box-dim {
  opacity: 0.18;
}

.hl-pin {
  position: absolute;
  top: -1px;
  left: -1px;
  padding: 1px 3px;
  font-family: var(--font-mono);
  font-size: 7px;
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
  transition: opacity 0.2s ease, border-color 0.2s ease, background 0.2s ease;
}

.point-card.active {
  background: var(--m-card-active);
  border-color: var(--m-accent);
}

.point-card.dimmed {
  opacity: 0.42;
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
