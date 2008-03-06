From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 1/2] firewire: fw-sbp2: set single-phase retry_limit
Date: Thu, 6 Mar 2008 09:40:51 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<200803060017.28424.jwilson@redhat.com>
In-Reply-To: <200803060017.28424.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803060940.51935.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Thursday 06 March 2008 12:17:28 am Jarod Wilson wrote:
> +/* Offset to transaction layer BUSY_TIMEOUT register (SBP-2 spec, seciton
> 6.2 */ +#define SBP2_BUSY_TIMEOUT		0x210

While tossing and turning in bed last night, it occurred to me that while this 
register is mandatory for SBP-2, its also possible it exists on other 
firewire devices, and thus should probably be CSR_BUSY_TIMEOUT. And hey, look 
at that! Its already defined as such in fw-transaction.h... Refreshed patches 
coming soon...

-- 
Jarod Wilson
jwilson@redhat.com



