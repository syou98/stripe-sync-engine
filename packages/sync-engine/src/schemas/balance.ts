import type { EntitySchema } from './types'

export const balanceSchema: EntitySchema = {
  properties: [
    'available',
    'pending',
    'object',
    'connect_reserved',
    'instant_available',
    'issuing',
    'livemode',
    'refund_and_dispute_prefunding',
  ],
} as const
