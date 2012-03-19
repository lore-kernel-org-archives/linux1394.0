Message-ID: <4F66F75E.6000608@ladisch.de>
Date: Mon, 19 Mar 2012 10:07:42 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: [PATCH 7/7] firewire: allow explicit flushing of iso packet
	completions
References: <4F5E607B.1010109@ladisch.de> <20120317112224.68de1303@stein>
	<4F6622CC.4080704@ladisch.de> <4F66242F.8090504@ladisch.de>
	<20120318224922.33d93f74@stein> <4F66F5ED.2090206@ladisch.de>
In-Reply-To: <4F66F5ED.2090206@ladisch.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> I looked through patches 1/7...7/7, smoke-tested them with coriander/
>> firedtv/ jackd/ kino/ snd-dice, ... committed the series to the branch
>> "iso-flush" at linux1394.git ...
>
> The important patches (6+7) aren't used by current code (expect maybe
> FFADO when using period sizes larger than 1024; I didn't test that).

And then I should implement raw1394_iso_recv_flush(), too.

Does anybody know why FFADO's ISOHANDLER_FLUSH_BEFORE_ITERATE is
disabled by default?
(The comments of STREAMPROCESSORMANAGER_ALLOW_DELAYED_PERIOD_SIGNAL
seem to indicate that some flushing would be useful, but I don't
know if these are related.)


Regards,
Clemens



