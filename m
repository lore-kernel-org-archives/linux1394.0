Date: Tue, 24 Oct 2006 22:21:04 +0200
From: Adrian Bunk <bunk@stusta.de>
Subject: 2.6.19-rc3: known unfixed regressions
Message-ID: <20061024202104.GF27968@stusta.de>
References: <Pine.LNX.4.64.0610231618510.3962@g5.osdl.org>
MIME-Version: 1.0
In-Reply-To: <Pine.LNX.4.64.0610231618510.3962@g5.osdl.org>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@osdl.org>, Andrew Morton <akpm@osdl.org>
Cc: Jiri Slaby <jirislaby@gmail.com>, Thierry Vignaud <tvignaud@mandriva.com>, Benjamin Herrenschmidt <benh@kernel.crashing.org>, ak@suse.de, linux-ide@vger.kernel.org, pavel@suse.cz, Jens Axboe <jens.axboe@oracle.com>, linux1394-devel@lists.sourceforge.net, Komuro <komurojun-mbn@nifty.com>, Christian <christiand59@web.de>, art@usfltd.com, linux-acpi@vger.kernel.org, Greg KH <greg@kroah.com>, "Michael S. Tsirkin" <mst@mellanox.co.il>, linux-pci@atrey.karlin.mff.cuni.cz, jgarzik@pobox.com, Martin Lorenz <martin@lorenz.eu.org>, Stephen Hemminger <shemminger@osdl.org>, len.brown@intel.com, davej@codemonkey.org.uk, cpufreq@lists.linux.org.uk, Alex Romosan <romosan@sycorax.lbl.gov>, Thomas Gleixner <tglx@linutronix.de>, linux-pm@osdl.org, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Mark Langsdorf <mark.langsdorf@amd.com>, teunis@wintersgift.com

This email lists some known unfixed regressions in 2.6.19-rc3 compared 
to 2.6.18.

If you find your name in the Cc header, you are either submitter of one
of the bugs, maintainer of an affectected subsystem or driver, a patch
of you caused a breakage or I'm considering you in any other way possibly
involved with one or more of these issues.

Due to the huge amount of recipients, please trim the Cc when answering.


Subject    : shutdown problem
References : http://lkml.org/lkml/2006/10/22/140
Submitter  : art@usfltd.com
             teunis@wintersgift.com
             Jiri Slaby <jirislaby@gmail.com>
Status     : unknown


Subject    : X60s: BUG()s, lose ACPI events after suspend/resume
References : http://lkml.org/lkml/2006/10/10/39
Submitter  : Martin Lorenz <martin@lorenz.eu.org>
Status     : unknown


Subject    : T60 stops triggering any ACPI events
References : http://lkml.org/lkml/2006/10/4/425
             http://lkml.org/lkml/2006/10/16/262
             http://bugzilla.kernel.org/show_bug.cgi?id=7408
Submitter  : "Michael S. Tsirkin" <mst@mellanox.co.il>
Status     : unknown


Subject    : sata-via doesn't detect anymore disks attached to VIA vt6421
References : http://bugzilla.kernel.org/show_bug.cgi?id=7255
Submitter  : Thierry Vignaud <tvignaud@mandriva.com>
Status     : unknown


Subject    : unable to rip cd
References : http://lkml.org/lkml/2006/10/13/100
Submitter  : Alex Romosan <romosan@sycorax.lbl.gov>
Status     : unknown


Subject    : SMP kernel can not generate ISA irq properly
References : http://lkml.org/lkml/2006/10/22/15
Submitter  : Komuro <komurojun-mbn@nifty.com>
Handled-By : Thomas Gleixner <tglx@linutronix.de>
Status     : Thomas will investigate


Subject    : ohci1394 on PPC_PMAC:
             pci_set_power_state() failure and breaking suspend
References : http://lkml.org/lkml/2006/10/24/13
Submitter  : Benjamin Herrenschmidt <benh@kernel.crashing.org>
Caused-By  : Stefan Richter <stefanr@s5r6.in-berlin.de>
             commit ea6104c22468239083857fa07425c312b1ecb424
Handled-By : Stefan Richter <stefanr@s5r6.in-berlin.de>
Status     : Stefan Richter: looking for an answer when to ignore
             the return code of pci_set_power_state


Subject    : cpufreq not working on AMD K8
References : http://lkml.org/lkml/2006/10/10/114
Submitter  : Christian <christiand59@web.de>
Handled-By : Mark Langsdorf <mark.langsdorf@amd.com>
Status     : Mark is investigating


Subject    : MSI errors during boot (CONFIG_PCI_MULTITHREAD_PROBE)
References : http://lkml.org/lkml/2006/10/16/291
Submitter  : Stephen Hemminger <shemminger@osdl.org>
Handled-By : Greg KH <greg@kroah.com>
Status     : Greg is working on a fix





