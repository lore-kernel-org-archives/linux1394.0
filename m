MIME-Version: 1.0
Date: Tue, 11 Mar 2014 08:08:06 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
Subject: Re: [PATCH] firewire: ohci: Fix config ROM overwrite race
In-Reply-To: <531E579C.6080506@hurleysoftware.com>
References: "\"<d2b91d4000e7e3a8d8de01d1fa3e148c@gatzka.org>	<1392396745-4279-1-git-send-email-peter@hurleysoftware.com>"
	<611df9cbfde2cc5ff37b75b306afb9ba@gatzka.org>"
	<530369E3.1020408@hurleysoftware.com>
	<2ec834ae1ccaff3ef93a32e5d59d93c0@gatzka.org>
	<531E579C.6080506@hurleysoftware.com>
Message-ID: <86e312110fc6c885e7139838bd874d5b@gatzka.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=UTF-8;
 format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net


> Stephan,
> 
> PCI write flushing shouldn't be necessary because the actual 
> ConfigROMmap
> update takes place on the bus reset (and writes are flushed as a side
> effect of the initiated reset), and thus is really orthogonal
> to the ohci->lock (which is strictly a cpu construct).

I don't agree. Write combining is a feature of a PCI/Host or PCI/PCI 
bridge and has nothing to do with OCHI (which is just a PCI device).

Regards,

Stephan



