import type { EntitySchema } from './types'

export const accountSchema: EntitySchema = {
  properties: [
    'id',
    'business_type',
    'capabilities',
    'company',
    'country',
    'email',
    'individual',
    'metadata',
    'requirements',
    'tos_acceptance',
    'type',
    'object',
    'business_profile',
    'charges_enabled',
    'controller',
    'created',
    'default_currency',
    'details_submitted',
    'external_accounts',
    'future_requirements',
    'groups',
    'payouts_enabled',
    'settings',
  ],
} as const
