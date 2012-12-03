Date: Mon, 3 Dec 2012 10:24:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: IPv6 over firewire
Message-ID: <20121203102425.4e1c4ac6@stein>
In-Reply-To: <50BC4154.1070506@gmail.com>
References: <50BC4154.1070506@gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Dec 03 Stephan Gatzka wrote:
> I'm just working on implementing IPv6 int firewire/net.c
> 
> Some basic stuff is already running and now I'm interested in if there 
> are other devices that a capable to run IPv6 over firewwire to test against?

OS X has got it implemented.  I have got OS X 10.4 as secondary OS on an
x86 Mac mini here which I could use for testing.  I am a complete newbie
WRT IPv6 though.

Not sure about IPv6 over 1394 in other OSs.  Stock drivers of Windows XP
support IP over 1394, but IPv6 is generally only an optional install on
Windows XP and I don't know whether RFC 3146 support is included.  (I
suspect not.)  Also not sure about the few 3rd party 1394 driver stacks for
Windows, or about the BSDs for that matter.
-- 
Stefan Richter
-=====-===-- ==-- ---==
http://arcgraph.de/sr/



