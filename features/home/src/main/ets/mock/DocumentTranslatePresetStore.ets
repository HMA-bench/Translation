import { UploadStatus, UploadedFileInfo } from '../types/DocumentTranslateTypes';

export interface DocumentTranslateFilePreset {
  name: string;
  size: string;
  sizeInBytes: number;
  uploadedBytes: number;
  progress: number;
  status: 'uploading' | 'paused' | 'completed' | 'failed';
  uri?: string;
  uploadSpeed?: string;
}

export class DocumentTranslatePresetStore {
  private static uploadedFilePresets: DocumentTranslateFilePreset[] | null = null;

  static setUploadedFiles(presets: DocumentTranslateFilePreset[]): void {
    const copiedPresets: DocumentTranslateFilePreset[] = [];
    presets.forEach((preset: DocumentTranslateFilePreset) => {
      copiedPresets.push(DocumentTranslatePresetStore.copyPreset(preset));
    });
    DocumentTranslatePresetStore.uploadedFilePresets = copiedPresets;
  }

  static consumeUploadedFiles(): UploadedFileInfo[] | null {
    if (!DocumentTranslatePresetStore.uploadedFilePresets) {
      return null;
    }

    const presets = DocumentTranslatePresetStore.uploadedFilePresets;
    DocumentTranslatePresetStore.uploadedFilePresets = null;

    const uploadedFiles: UploadedFileInfo[] = [];
    presets.forEach((preset: DocumentTranslateFilePreset) => {
      uploadedFiles.push(DocumentTranslatePresetStore.createUploadedFile(preset));
    });
    return uploadedFiles;
  }

  static clear(): void {
    DocumentTranslatePresetStore.uploadedFilePresets = null;
  }

  private static copyPreset(preset: DocumentTranslateFilePreset): DocumentTranslateFilePreset {
    return {
      name: preset.name,
      size: preset.size,
      sizeInBytes: preset.sizeInBytes,
      uploadedBytes: preset.uploadedBytes,
      progress: preset.progress,
      status: preset.status,
      uri: preset.uri,
      uploadSpeed: preset.uploadSpeed
    };
  }

  private static createUploadedFile(preset: DocumentTranslateFilePreset): UploadedFileInfo {
    const file = new UploadedFileInfo();
    file.name = preset.name;
    file.size = preset.size;
    file.uri = preset.uri ?? `preset://${preset.name}`;
    file.sizeInBytes = preset.sizeInBytes;
    file.uploadedBytes = preset.uploadedBytes;
    file.progress = preset.progress;
    file.status = DocumentTranslatePresetStore.mapStatus(preset.status);
    file.uploadSpeed = preset.uploadSpeed ?? '0KB/s';
    return file;
  }

  private static mapStatus(status: string): UploadStatus {
    switch (status) {
      case 'paused':
        return UploadStatus.PAUSED;
      case 'completed':
        return UploadStatus.COMPLETED;
      case 'failed':
        return UploadStatus.FAILED;
      default:
        return UploadStatus.UPLOADING;
    }
  }
}
