From: Andreas Plesch <plesch@fas.harvard.edu>
MIME-Version: 1.0
Message-ID: <17394.33874.983458.914288@fels.sger.harvard.edu>
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
In-Reply-To: <43F23D4C.2060303@s5r6.in-berlin.de>
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
	<43EE574D.50301@s5r6.in-berlin.de>
	<17392.60453.542960.329839@fels.sger.harvard.edu>
	<43F0FBA9.90500@s5r6.in-berlin.de>
	<17393.5791.721345.486171@fels.sger.harvard.edu>
	<43F23D4C.2060303@s5r6.in-berlin.de>
Reply-To: andreas_plesch@harvard.edu
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 14 17:34:15 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hello,

>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

    Stefan> Andreas Plesch wrote:
    >>>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de>
    >>>>>>> writes:

    Stefan> (Please keep linux1394-devel Cc'd. You don't need to
    Stefan> subscribe there; after all I dragged you into this... ;-)

    Stefan> Thanks a lot for testing.

I somehow found time and it is in my own interest as well.

    Stefan> Whatever the problem is here, it is not caused by
    Stefan> sbp2. What about the original kernel 2.6.14-gentoo-r5?
    Stefan> What if you enable "excessive debugging output" for the
    Stefan> 1394 drivers?
    >>  Hm, I enabled excessive debugging output and reloaded the
    >> modules. ohci1394 is now much more verbose when loading but
    >> otherwise I cannot see anything which would indicate a problem
    >> except that I I cannot trigger any reaction from plugging in
    >> the DVD drive.

    Stefan> The log below looks like the drive is not recognized at
    Stefan> the very lowest hardware level. Are you sure the hardware
    Stefan> is intact? Do you have a last known good kernel around
    Stefan> which you could boot into to check?

I connected the drive to two more PCs. One of those is the PC I had
successfully used earlier with the drive, the other a newish Dell. The
upshot is that neither linux 2.6 nor win xp or win2k recognized the
drive in any way, so I have to assume the hardware is defective. Maybe
too much hotplugging damaged the IDE to firewire circuitry. I
disassembled it and will try to connect the IDE drive directly but this
may not be of interest to this group.

    >> echo "1" > /sys/bus/ieee1394/rescan also does not result in any
    >> kernel messages. Should it ?

    Stefan> This is a rather high-level functionality which lets
    Stefan> Linux' generic device management look through all device
    Stefan> abstractions which the ieee1394 base driver
    Stefan> instantiated. This is only useful if ieee1394 was fully
    Stefan> able to scan all 1394 devices but 1394 highlevel drivers
    Stefan> (protocol drivers like sbp2, eth1394, video1394) were not
    Stefan> already attached to the generic devices or were detached
    Stefan> from them; both can only happen by manual
    Stefan> intervention. Anyway, none of this is important here.

Thanks for the explanation in any case.

    >> Would it be advantageous to upgrade to 2.6.15 ?

    Stefan> I am quite certain this won't help, especially since you
    Stefan> already tried the patchset which contains the only
    Stefan> FireWire patch which brings devices to live which appear
    Stefan> completely absent like in your log (patch "ieee1394:
    Stefan> resume remote ports when starting a host (fixes device
    Stefan> recognition)", available in 2.6.15, also in the patchset
    Stefan> for 2.6.14 on my site.

Yes, I had grabbed the latest patch from your site and had applied it
without complaints.

At some point I may try to connect our DV camera since DV and DVD
editing seem to have reached a level comfortable to me.

Please let me know if there is anything else I can do.

best, Andreas 

-- 
Andreas Plesch 
Research Associate        Harvard U.
Dep. of Earth and Planetary Sciences
20 Oxford St.   Cambridge, MA, 02138
Tel. 1-617-495-2356      Fax.: -7660
http://structure.harvard.edu/~plesch




