Subject: Re: [libdc] EINTR and DC1394_CAPTURE_POLICY_WAIT
From: Damien Douxchamps <ddouxcha@is.naist.jp>
In-Reply-To: <47D7DCB9.9050002@s5r6.in-berlin.de>
References: <47D58576.403@astraw.com>
	<1205177068.12829.15.camel@aries.csail.mit.edu>
	<1205286525.5922.10.camel@spiff>	<1205287774.12500.2.camel@pisces.mit.edu>
	<1205290554.5922.73.camel@spiff> <47D7DCB9.9050002@s5r6.in-berlin.de>
Date: Fri, 14 Mar 2008 11:44:21 +0900
Message-Id: <1205462661.5926.16.camel@spiff>
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stephan, David,

On Wed, 2008-03-12 at 14:38 +0100, Stefan Richter wrote:
> (adding Cc: linux1394-devel)

[snip]

> So, if you guys think that
> 
>  	if (signal_pending(current))
> -		return -EINTR;
> +		return -ERESTARTSYS;
> 
> in video1394 is non-intrusive enough, then we should do it.  And if you
> think that this fix is really safe and required, then you/we/I can
> submit it to the few currently maintained "-stable" kernel branches as
> well, so that distributors pick it up soon.

I'm not knowledgeable enough to sign-off this change, but David most
certainly is ;) We should still patch libdc1394 for compatibility with
older kernels.

-- 
Damien 高原 Douxchamps
Assistant Professor, Image Processing Laboratory, NAIST
http://damien.douxchamps.net/





