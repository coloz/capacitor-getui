import { WebPlugin } from '@capacitor/core';

import type {
  AcceptedResult,
  ClientIdResult,
  GetuiPermissionStatus,
  GetuiPlugin,
  GetuiState,
  SendMessageResult,
  StatusResult,
  VersionResult,
} from './definitions';

export class GetuiWeb extends WebPlugin implements GetuiPlugin {
  async initialize(): Promise<GetuiState> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async getClientId(): Promise<ClientIdResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async getVersion(): Promise<VersionResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async getStatus(): Promise<StatusResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async setPushEnabled(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async bindAlias(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async unbindAlias(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async setTags(): Promise<AcceptedResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async queryTags(): Promise<AcceptedResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async setSilentTime(): Promise<AcceptedResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async setBadge(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async resetBadge(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async runBackgroundEnable(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async setChannelId(): Promise<void> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async sendFeedbackMessage(): Promise<AcceptedResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async sendMessage(): Promise<SendMessageResult> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async handleApplinkFeedback(): Promise<{ payload?: string }> {
    throw this.unimplemented('Getui is only available on native platforms.');
  }

  async checkPermissions(): Promise<GetuiPermissionStatus> {
    return { notifications: 'prompt' };
  }

  async requestPermissions(): Promise<GetuiPermissionStatus> {
    return { notifications: 'prompt' };
  }
}
