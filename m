MIME-Version: 1.0
Date: Wed, 22 Jan 2014 15:30:43 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: race condition when setting config ROM
In-Reply-To: <20140122144949.061ae3ff@stein>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<20140122144949.061ae3ff@stein>
Message-ID: <05958fc8e20cc385e3924943e123f1ba@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net


> Are the target OHCIs claiming compatibility with OHCI-1394 1.0 or 1.1?
> If the former, then transient corruptions of the ConfigROM image are 
> just a
> fact of life.
> https://ieee1394.wiki.kernel.org/index.php/OHCI_Changelogs

Definitely ohci 1.1. It's TI TSB82AA2B.

Regards,

Stephan



