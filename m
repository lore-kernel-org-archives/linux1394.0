From: Dmitry Torokhov <dtor_core@ameritech.net>
Subject: Re: 100% repeatable way to send firewire out to lunch permanently on 2.6.8.1
References: <73daea8c7894ee1ac48c205bee8e7f43@localhost>
In-Reply-To: <73daea8c7894ee1ac48c205bee8e7f43@localhost>
MIME-Version: 1.0
Message-Id: <200409082119.56354.dtor_core@ameritech.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep  8 19:21:04 2004
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

On Wednesday 08 September 2004 04:31 pm, Stefan Richter wrote:
> On 2004-09-05 Dan Hollis wrote:
> > sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
> ...
> > Attached scsi CD-ROM sr0 at scsi1, channel 0, id 0, lun 0
> > Attached scsi generic sg0 at scsi0, channel 0, id 0, lun 0,  type 0
> > Attached scsi generic sg1 at scsi1, channel 0, id 0, lun 0,  type 5
> > 
> > cat /proc/scsi/scsi, it shows up
> > 
> > now turn drive off
> > 
> > ieee1394: Node changed: 0-01:1023 -> 0-00:1023
> > ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00309995505516f8]
> > 
> > and now...
> > cat /proc/scsi/scsi
> > 
> > entire firewire system is permanently out to lunch. the cat hangs and 
> > can't 
> > be kill -9'd, no hotplug ever works again, the only solution is a 
> > complete 
> > reboot.
> 
> I have only one SCSI host adapter here (sbp2), kernel 2.6.8.1,
> sbp2 Rev 1232, x86 platform, uniprocessor. I cannot repeat what
> you described. Perhaps the problem only shows up when more sg or
> sr devices (or host adapters) are involved. But there have been
> similar incidents here recently where processes accessing scsi
> device files became stuck after device removals. I will try again
> later with two sr devices.
>

Do you have an HD or a CD attached? I have a DVD-writer at the end of
a daisy chain and it locks up SCSI subsystem (not 1394! as far as I can
tell) if I turn it off. 
 
> What we see is not necessarily sbp2's fault, it may also be a bug
> in one of the scsi drivers, or in the interaction between sbp2 and
> scsi.

I think it is sr_mod at fault as my hard trive survives switching on
and off and if I rmmod sr_mod before turning off the DVD-RW everything
is fine also.

-- 
Dmitry



