Date: Tue, 20 Mar 2012 09:46:33 +1030
From: Jonathan Woithe <jwoithe@just42.net>
Subject: Re: [FFADO-devel] [PATCH 7/7] firewire: allow explicit flushing of
	iso packet completions
Message-ID: <20120319231633.GF4924@marvin.atrad.com.au>
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
	<20120318224922.33d93f74@stein> <4F66F5ED.2090206@ladisch.de>
	<4F66F75E.6000608@ladisch.de>
MIME-Version: 1.0
In-Reply-To: <4F66F75E.6000608@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: ffado-devel@lists.sourceforge.net, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, jwoithe@just42.net

Hi Clemens

> Does anybody know why FFADO's ISOHANDLER_FLUSH_BEFORE_ITERATE is
> disabled by default?
> (The comments of STREAMPROCESSORMANAGER_ALLOW_DELAYED_PERIOD_SIGNAL
> seem to indicate that some flushing would be useful, but I don't
> know if these are related.)

No, sorry, no idea.  I've never really delved into the streaming code to
that low a level.  I can only suggest possible reasons: for example, it may
have upset the old stack, or perhaps some firewire cards can't cope with the
effects.  However, these are all really just guesses.

> Okay, my tests show that this is called very soon after getting
> an interrupt from the fw stream, and so it hardly ever happens that
> there is some packet to flush, especially when using small period sizes.

Hmm, so it may be an early optimisation that was done but which proved
unnecessary or ineffective later on.  The comments associated with
STREAMPROCESSORMANAGER_ALLOW_DELAYED_PERIOD_SIGNAL may date from that
earlier time.

Regards
  jonathan



