Message-ID: <46D6624B.3060108@s5r6.in-berlin.de>
Date: Thu, 30 Aug 2007 08:23:07 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: fw-sbp2 login troubles
References: <46ACE527.1060408@s5r6.in-berlin.de>
	<20070729202532.GA8001@EIS>	<46AD06A0.9050906@s5r6.in-berlin.de>	<20070729215158.GA9479@EIS>
	<20070805101536.GA7893@EIS>	<46BD6D2C.8000509@s5r6.in-berlin.de>
	<20070829234839.GA8184@EIS>
In-Reply-To: <20070829234839.GA8184@EIS>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andreas Klauer <Andreas.Klauer@metamorpher.de>
Cc: linux1394-devel@lists.sourceforge.net

Andreas Klauer wrote:
> I tested again with the 2.6.22_ieee1394_v557.patch.bz2.
> Turned it on and off again twice; dmesg output below.
> 
> The unresponsiveness is gone during the 'orb reply timed out' part, 
> however when turning the device off, the system hangs until the 
> 'released fw2.1' message appears, so maybe there is still a big lock 
> in place?

What has changed is that fw-sbp2 uses an own thread for logins and
reconnects.  But sbp2_remove [sbp2_release_target,
sbp2_send_management_orb(logout ORB), wait_for_completion_timeout] still
runs in the context of the kernel-wide shared events thread.  That
thread has other important duties like input event handling and should
never get time-consuming jobs to do like waiting for SBP-2 timeouts.

My main PC has a dual core CPU and starts two events threads, therefore
I don't notice such blockage.

I don't know what the best course of action is:
  - use a considerably shorter timeout for logout from sbp2_remove,
  - don't wait for status write in sbp2_remove at all,
  - let sbp2_remove schedule sbp2_release_target in its private
    workqueue.
The former have the drawback that they don't address SCSI command
timeouts in the shutdown path.  The latter may involve object lifetime
issues.

> The hang upon turning the device off also occurs when using the 
> Creative Audigy Controller (which detects the devices fine though).
> There are also timeouts for this controller when turning the device 
> off but this could be normal (since the device is turned off after all).

I may be able to do find out more about it.  (I just don't have time at
the moment.)  When I switch off the PSU of my dual LU device (IOI
FWB-IDE01AB with INIC-2430L chip), the drives and probably the link are
powered off but the PHY is still active, using bus power.  AFAIR the
ieee1394 stack never had a problem with this, but the firewire stack
considers the FWB-IDE01AB and its drives still powered on, therefore the
drivers continue to send commands.  Perhaps the same problem happens
when pushing the "soft power off" button of WD enclosures:
https://bugzilla.redhat.com/bugzilla/show_bug.cgi?id=243210

> It would be nice if ALi detected the devices too... ;-)

Indeed.
-- 
Stefan Richter
-=====-=-=== =--- ====-
http://arcgraph.de/sr/



