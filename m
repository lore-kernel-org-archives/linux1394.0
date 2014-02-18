MIME-Version: 1.0
Date: Tue, 18 Feb 2014 10:57:11 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
In-Reply-To: <1392396745-4279-1-git-send-email-peter@hurleysoftware.com>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>
Message-ID: <611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Peter,

> Does the patch below fix your observable error?

unfortunately not. In addition, we now get CRC errors for several config 
ROMs.

Please note that we have upto 30 firewire nodes on a single bus.

Let me investigate the stuff a bit further, I think in 2 weeks I will 
come up with a solution that at least works reliable in my scenario.

Right now it seems that only avoiding the "split config ROM update" by 
forbidding block read request to config ROM will help.

Regards,

Stephan



