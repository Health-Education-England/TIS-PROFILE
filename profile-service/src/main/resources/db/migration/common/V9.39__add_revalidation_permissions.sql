INSERT INTO `Permission` (`name`, `type`, `description`, `principal`, `resource`, `actions`, `effect`)
VALUES
    ('revalidation:modify',
     'REVALIDATION',
     'Can manage revalidation recommendations, notes and connections',
     'tis:profile::user:',
     'tis:revalidation:-:trainee:',
     'Create,Update',
     'Allow'),
    ('revalidation:submit',
     'REVALIDATION',
     'Can submit revalidation recommendations to the GMC',
     'tis:profile::user:',
     'tis:revalidation:-:recommendation:',
     'SubmitGmc',
     'Allow'),
    ('revalidation:beta',
     'REVALIDATION',
     'Can view revalidation features marked as beta',
     'tis:profile::user:',
     'tis:revalidation:-:beta:',
     'View',
     'Allow')
ON DUPLICATE KEY UPDATE `name` = `name`;

INSERT INTO `RolePermission` (`roleName`, `permissionName`)
VALUES
    ('RevalAdmin', 'revalidation:modify'),
    ('RevalApprover', 'revalidation:modify'),
    ('RevalApprover', 'revalidation:submit'),
    ('RevalBeta', 'revalidation:beta')
ON DUPLICATE KEY UPDATE `roleName` = `roleName`;
