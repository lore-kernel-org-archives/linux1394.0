MIME-Version: 1.0
Date: Tue, 18 Feb 2014 15:41:58 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
In-Reply-To: <530369E3.1020408@hurleysoftware.com>
References: <d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>
	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>
	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>
	<530369E3.1020408@hurleysoftware.com>
Message-ID: <2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

And I forgot something to mention.

In any case, if we have the "split config ROM update", we have to issue 
a flush_writes() after setting register ConfigRomMap while holding the 
spin lock.
Otherwise, Host-PCI bridges might delay the PCI writes.

Nevertheless, this only helps a bit.

Regards,

Stephan




