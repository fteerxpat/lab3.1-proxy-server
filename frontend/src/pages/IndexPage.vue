<template>
  <q-page padding>
    <div class="text-h4 q-mb-md">
      System Info (Proxy Demo)
    </div>

    <div class="q-mb-md row items-center q-gutter-sm">
      <q-btn
        color="primary"
        label="Reload Info"
        :loading="loading"
        @click="fetchInfo"
      />
      <span v-if="errorMessage" class="text-negative">
        {{ errorMessage }}
      </span>
    </div>

    <q-spinner v-if="loading" color="primary" size="2em" />

    <div v-else-if="info" class="row q-col-gutter-md">
      <!-- Git Info Card -->
      <div class="col-12 col-md-6" v-if="info.git">
        <q-card class="my-card bg-grey-2">
          <q-card-section>
            <div class="text-h6">{{ info.git.title }}</div>
          </q-card-section>
          <q-card-section>
            {{ info.git.detail }}
          </q-card-section>
        </q-card>
      </div>

      <!-- Docker Info Card -->
      <div class="col-12 col-md-6" v-if="info.docker">
        <q-card class="my-card bg-blue-1">
          <q-card-section>
            <div class="text-h6">{{ info.docker.title }}</div>
          </q-card-section>
          <q-card-section>
            {{ info.docker.detail }}
          </q-card-section>
        </q-card>
      </div>

      <!-- Student Info Card -->
      <div class="col-12" v-if="info.student">
        <q-card class="my-card bg-green-1">
          <q-card-section>
            <div class="text-h6">Student Info</div>
          </q-card-section>
          <q-card-section>
            <div><strong>Name:</strong> {{ info.student.name }}</div>
            <div><strong>Code:</strong> {{ info.student.code }}</div>
          </q-card-section>
        </q-card>
      </div>
    </div>
  </q-page>
</template>

<script setup>
import { ref, onMounted } from 'vue';
import axios from 'axios';

// Use relative path for API, relying on Nginx proxy
const API_ENDPOINT = '/api/task';

const info = ref(null);
const loading = ref(false);
const errorMessage = ref('');

const fetchInfo = async () => {
  loading.value = true;
  errorMessage.value = '';
  info.value = null;

  try {
    const res = await axios.get(API_ENDPOINT);
    info.value = res.data; 
  } catch (err) {
    console.error('API Error:', err);
    errorMessage.value = 'ไม่สามารถดึงข้อมูลจาก ' + API_ENDPOINT + ' ได้';
  } finally {
    loading.value = false;
  }
};

onMounted(fetchInfo);
</script>
