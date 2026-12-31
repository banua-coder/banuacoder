<script setup lang="ts">
import { computed } from 'vue'

const props = withDefaults(
  defineProps<{
    plate?: 'blue' | 'chalk' | 'ink'
    folio?: string
    sectionRight?: string
    numeral?: string
    numeralSize?: string
    page?: string
    hideHeader?: boolean
    hideFooter?: boolean
  }>(),
  {
    plate: 'chalk',
    folio: '',
    sectionRight: 'BAPENDA KOTA PALU · MODERNISASI DIGITAL',
    numeral: '',
    numeralSize: '210px',
    page: '',
    hideHeader: false,
    hideFooter: false,
  },
)

const plateClass = computed(() => `plate-${props.plate}`)
</script>

<template>
  <div
    :class="plateClass"
    class="w-full h-full relative overflow-hidden flex flex-col justify-between px-9 py-5 select-none"
    style="width: 980px; height: 551.25px;"
  >
    <!-- Giant tonal background numeral -->
    <div
      v-if="numeral"
      aria-hidden="true"
      class="tonal-numeral absolute right-5 bottom-8 z-0 pointer-events-none"
      :style="{ fontSize: numeralSize }"
    >
      {{ numeral }}
    </div>

    <!-- Top running folio bar -->
    <header
      v-if="!hideHeader"
      class="relative z-10 flex items-center justify-between pb-2.5 hairline-b shrink-0"
    >
      <div class="flex items-center gap-3">
        <span class="folio signal font-medium">{{ folio }}</span>
      </div>
      <div class="folio mute">{{ sectionRight }}</div>
    </header>

    <!-- Main content area -->
    <main class="relative z-10 flex-1 flex flex-col justify-center min-h-0 overflow-hidden py-2">
      <slot />
    </main>

    <!-- Bottom running bar -->
    <footer
      v-if="!hideFooter"
      class="relative z-10 flex items-center justify-between pt-2.5 hairline-t shrink-0"
    >
      <span class="folio mute">PT BANUA CODER INDONESIA · PALU, SULAWESI TENGAH</span>
      <span v-if="page" class="folio mute mono-figure">{{ page }}</span>
    </footer>
  </div>
</template>
