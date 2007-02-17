Message-ID: <45D76291.5080205@s5r6.in-berlin.de>
Date: Sat, 17 Feb 2007 21:16:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Juju isochronous receive
References: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
In-Reply-To: <59ad55d30702161432p2f0f0829g707880a4f3104946@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Kristian Høgsberg wrote:
> I had some problems with the dual buffer receive
> feature, and it turns out that only OHCI 1.1 and later supports this,

Now that you say it: The OHCI 1.0 spec does indeed not mention
dual-buffer isochronous reception. Incidentally, the PC where I did a
quick compile test of your new patches has currently two OHCI 1.0
controllers (a NEC one and a popular VIA one). I wonder why this issue
didn't come across the list before. Doesn't anybody use dual-buffer
reception? Or maybe there were reports and I forgot them.
-- 
Stefan Richter
-=====-=-=== --=- =---=
http://arcgraph.de/sr/



