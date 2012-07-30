Message-ID: <5016F62B.8020004@redhat.com>
Date: Mon, 30 Jul 2012 14:01:31 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: enabling a target with no luns
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Chris Boot <bootc@bootc.net>
Cc: target-devel <target-devel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

Hi Chris,

>>>From drivers/target/sbp/sbp_target.c sbp_tpg_store_enable() (line 2361):

if (val) {
        if (sbp_count_se_tpg_luns(&tpg->se_tpg) == 0) {
                pr_err("Cannot enable a target with no LUNs!\n");
                return -EINVAL;
        }
}...

rtslib enables TPGs when they are created (before luns have been added),
and thus triggers this -EINVAL. Is this check strictly necessary for sbp?

Thanks -- Regards -- Andy



