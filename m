Subject: Re: RFC, patch: ignore "inactive" link
References: <200210262225.g9QMPPvZ019107@hirsch.in-berlin.de>
In-Reply-To: <200210262225.g9QMPPvZ019107@hirsch.in-berlin.de> (Stefan
 Richter's message of "Sun, 27 Oct 2002 00:28:24 +0200 (CEST)")
From: Daniel Pittman <daniel@rimspace.net>
Message-ID: <8765vomyim.fsf@enki.rimspace.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Oct 26 19:02:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Alexey Marinichev <lyosha-1394@lyosha.no-ip.org>, Keith Baker <syzygy@pubnix.org>

On Sun, 27 Oct 2002, Stefan Richter wrote:
> There have been some SBP-2 devices (IDE drive enclosures) spotted
> in the wilderness that suffer these symptoms:
> - work with Windows and OSX but not with Linux
> - /proc and gscanbus show their link layer as inactive

[...]

> Do the devices report an inactive link because /a/ stupid firmware,
> /b/ conspiration against Linux, or /c/ a deficiency in Linux drivers
> (power manager...)?
> 
> The attached patch which is derived from Jozef Hatala's patch
> (I cannot find his email address here) would be the solution to
> /a/ and /b/, or at least a useful hack that works around /c/.
> 
> Could somebody who owns one of the problematic devices test the
> patch? 

The code itself is fine, but...

> Before you load other 1394 drivers, do a "modprobe ieee1394
> ignore_inactive_link=1". 

...unless someone has made the kernel support module parameters for
built in code, I would like to have some other way of specifying this to
the ieee1394 layer, please.

I really don't like using modules unless I have to, so I would much
rather have an additional command like parameter as well, please.

> I do not have such a device here, nor do I have the standard documents
> to look up the theory.

It works for my external New Motion firewire enclosure which, for
reference, returns Link Active as "off" when either a DVD burner /or/ a
hard disk is present inside it. This is unrelated to scanning the
device, as well, since it /never/ returns this to me...

        Daniel

-- 
Lights blur shifting slightly, always the rain.
He's there hunting nightly, driven by pain.
Burns fast shining brightly, dies in vain.
He's there, speaking lightly of life in pain.
        -- Covenant, _Replicant_



