From: Jarod Wilson <jarod@redhat.com>
Subject: Re: [PATCH revised] ieee1394: sbp2: add workarounds for 2nd and 3rd
	generation iPods
Date: Wed, 28 Jan 2009 22:21:50 -0500
References: <tkrat.6fe4fe5b72231863@s5r6.in-berlin.de>
	<tkrat.a24a8ff6f4c5711f@s5r6.in-berlin.de>
	<tkrat.9a5f1819d300396d@s5r6.in-berlin.de>
In-Reply-To: <tkrat.9a5f1819d300396d@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200901282221.50245.jarod@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Wednesday 28 January 2009 18:13:20 Stefan Richter wrote:
> as per https://bugs.launchpad.net/bugs/294391.  These got one sample of
> each iPod generation going.  However there still occurred I/O stalls
> with the 3rd generation iPod which remain undiagnosed at the time of
> this writing.
>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Same workarounds do the trick on the new stack, should be good to go
here too.

Acked-by: Jarod Wilson <jarod@redhat.com>

-- 
Jarod Wilson
jarod@redhat.com




