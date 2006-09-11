Message-ID: <45059C3F.20701@s5r6.in-berlin.de>
Date: Mon, 11 Sep 2006 19:26:23 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2 driver error handling
References: <BAY120-DAV6671D0A6F029F2174F91DB02A0@phx.gbl>
In-Reply-To: <BAY120-DAV6671D0A6F029F2174F91DB02A0@phx.gbl>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: will <nodenet@hotmail.com>
Cc: linux1394-devel@lists.sourceforge.net

will wrote:
> Thanks very much for the reply, what you're saying makes sense. Currently
> the device reset handler seems to be issuing a fetch agent reset, however I
> can see that a command abort is issued and presumably at this point the
> drive will not respond ready when the SCSI layer queries the device which I
> think is it's basis for marking it offline.
> 
> One thing I did spot, but which seems to make no difference was the return
> code from the device reset handler in sbp2 is opposite of what's expected by
> the SCSI error handler. The SCSI error handler seems to expect a non zero
> for success and a 0 for failure. 0 results in escalation of the error
> handler, currently I believe a zero (SUCCESS) is being sent regardless.

Documentation/scsi/scsi_mid_low_api.txt says we should return SUCCESS if
the command was aborted, FAILED otherwise. sbp2 should get the macros
SUCCESS and FAILED from include/scsi/scsi.h. There they are defined as
0x2002 and 0x2003. drivers/scsi/scsi_error.c::scsi_eh_abort_cmds()
checks whether the ->eh_abort_handler() returned == SUCCESS. If it did
and if the device is still marked online, a TEST UNIT READY command is sent.

You have a point though that we might pass the TEST UNIT READY through
too early. I never got that idea. The latest driver code...

> I'm going to try to download the latest sbp2.c and see how this goes. I'll
> let you know what the results are for this.

...might have this fixed nevertheless. Particularly, patch "ieee1394:
sbp2: safer agent reset in error handlers".

But perhaps we need to be even more cautious than that. Please check if
you still get failures of TEST UNIT READY after agent reset with patched
drivers. Also please check if TEST UNIT READY is really the /first/
command after an agent reset. SCSI command logging can be enabled with
something like
# echo 9216 > /sys/module/scsi_mod/parameters/scsi_logging_level
if the respective kernel configuration option was set. (You probably did
that already...)

Thanks for the hint,
-- 
Stefan Richter
-=====-=-==- =--= -=-==
http://arcgraph.de/sr/



