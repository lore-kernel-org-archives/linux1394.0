Message-Id: <200306151601.h5FG1onX025708@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: rebuild modules ieee1394 only?
In-Reply-To: <20030615125245.GA998@linnie.riede.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jun 15 09:03:02 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: wriede@riede.org, hensley@cs.unc.edu

On 15 Jun, Willem Riede wrote:
> if you want to continue using the distributed kernel 
> with one extra module, copying the config that matches your architecture, say
> "cp configs/kernel-2.4.20-i686.config .config" and then remove the custom from
> Makefile is a quick and convenient method.

OK, so I reword my warning:

Do this only after copying the .config that RedHat used for
their binary kernel package and if you know how to recover in
case of a defective /lib/modules/${KERNELRELEASE}.
-- 
Stefan Richter
-=====-=--== -==- -====
http://arcgraph.de/sr/




