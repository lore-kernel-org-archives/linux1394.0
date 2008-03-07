From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH 2/2 update 2] firewire: fw-sbp2: set dual-phase cycle_limit
Date: Fri, 7 Mar 2008 01:41:09 -0500
References: <200803060015.40357.jwilson@redhat.com>
	<200803060030.22754.jwilson@redhat.com>
	<200803070136.28170.jwilson@redhat.com>
In-Reply-To: <200803070136.28170.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803070141.09193.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Friday 07 March 2008 01:36:28 am Jarod Wilson wrote:
> Try to write dual-phase retry protocol limits to BUSY_TIMEOUT register.
> - The dual-phase retry protocol is optional to implement, and if not
>   supported, writes to the dual-phase portion of the register will be
>   ignored. We try to write the original 1394-1995 default here.
> - In the case of devices that are also SBP-3-compliant, all writes are
>   ignored, as the register is read-only, but contains single-phase retry of
>   15, which is what we're trying to set for all SBP-2 device anyway, so
> this write attempt is safe and yields more consistent behavior for all
> devices.
>
> See section 8.3.2.3.5 of the 1394-1995 spec, section 6.2 of the SBP-2 spec,
> and section 6.4 of the SBP-3 spec for further details.
>
> Signed-off-by: Jarod Wilson <jwilson@redhat.com>
> ---
>
> Update: refresh for updated patch 1/2 using CSR_BUSY_TIMEOUT

Gah. Text got wrapped. Update 3 coming in a sec. Its been a long night.

-- 
Jarod Wilson
jwilson@redhat.com



