Message-ID: <4F67A1C4.4040104@ladisch.de>
Date: Mon, 19 Mar 2012 22:14:44 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 7/7] firewire: allow explicit flushing of iso packet
	completions
References: <4F5E607B.1010109@ladisch.de>
	<20120317112224.68de1303@stein>	<4F6622CC.4080704@ladisch.de>
	<4F66242F.8090504@ladisch.de>	<20120318224922.33d93f74@stein>
	<4F66F5ED.2090206@ladisch.de> <4F66F75E.6000608@ladisch.de>
In-Reply-To: <4F66F75E.6000608@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ffado-devel@lists.sourceforge.net
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> Does anybody know why FFADO's ISOHANDLER_FLUSH_BEFORE_ITERATE is
> disabled by default?

Okay, my tests show that this is called very soon after getting
an interrupt from the fw stream, and so it hardly ever happens that
there is some packet to flush, especially when using small period sizes.


Regards,
Clemens




