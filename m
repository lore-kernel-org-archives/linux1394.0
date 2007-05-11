Message-ID: <4644CD1B.4000408@s5r6.in-berlin.de>
Date: Fri, 11 May 2007 22:07:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch 3/3] Use menuconfig objects II - IEEE1394
References: <200705110543.l4B5hclt007510@shell0.pdx.osdl.net>
	<4644CC20.5080001@s5r6.in-berlin.de>
In-Reply-To: <4644CC20.5080001@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jan Engelhardt <jengelh@gmx.de>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net

I wrote:
> Maybe something like this:
...
> choice
> 	prompt "IEEE 1394 driver stack"
> 
> config IEEE1394_JUJU
> 	bool "The new one"
> 	depends on EXPERIMENTAL
> 	help
> 	  It's all new.
> 
> config IEEE1394_LINUX1394
> 	bool "The old one"
> 	depends on PCI || BROKEN
> 	help
> 	  What you know and love.  (Don't you?)
> 
> config BOTH
         ^^^^IEEE1394_BOTH
> 	bool "Both"
> 	depends on EXPERIMENTAL && (PCI || BROKEN)
> 	help
> 	  Can't decide?
> 	  Then you can have both.  Don't trick yourself though.
> 
> endchoice
> 
> if IEEE1394_JUJU
                   || IEEE1394_BOTH
> 
> # to be included from drivers/firewire
> config FIREWIRE
> 	tristate
> 	default IEEE1394_SUPPORT
> 
> comment "Options for the new stack"
> 	depends on IEEE1394_LINUX1394
                   ^^^^^^^^^^^^^^^^^^IEEE1394_BOTH
> # fw-ohci and fw-sbp2 follow
> 
> endif # IEEE1394_JUJU
> 
> if IEEE1394_LINUX1394
                        || IEEE1394_BOTH
> config IEEE1394
> 	tristate
> 	default IEEE1394_SUPPORT
> 
> comment "Options for the old stack"
> 	depends on IEEE1394_JUJU
                   ^^^^^^^^^^^^^IEEE1394_BOTH
> # debug option, pcilynx, ohci1394, sbp2, etc. follow
> 
> endif # IEEE1394_LINUX1394
> 
> endif # IEEE1394_SUPPORT
> 

(You knew what I meant.)
-- 
Stefan Richter
-=====-=-=== -=-= -=-==
http://arcgraph.de/sr/



