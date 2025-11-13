import type { EntitySchema } from './types'

export const capabilitySchema: EntitySchema = {
  properties: [
    'id',
    'account',
    'requested',
    'requirements',
    'status',
    'object',
    'future_requirements',
    'requested_at',
    'last_synced_at',
  ],
} as const
