Message-ID: <478BA3DC.4000707@s5r6.in-berlin.de>
Date: Mon, 14 Jan 2008 19:03:08 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: ieee1394-driver, kernel-version 2.4.31
References: <1E153352C77D7E459574AF0FAABEC1F604A3C7@HBMNTX3.hbm.com>
In-Reply-To: <1E153352C77D7E459574AF0FAABEC1F604A3C7@HBMNTX3.hbm.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Moder, Ralf" <Ralf.Moder@hbm.com>
Cc: linux1394-devel@lists.sourceforge.net

Ralf Moder wrote:
> All Node-Ids are recognized and printed. But in the function
> "nodemgr_update_node(..)"
[...]
> the function ud->driver->update(ud) is not called for every
> recognized node.
>  
> Why?

I am not familiar anymore with the Linux 2.4 nodemgr code (or never
familiarized myself with it), but here is how it is supposed to work in
principle:

We deal with nodes as per the bus topology which we got from the self ID
buffer of the controller.  If the self ID stage of the bus
selfconfiguration succeeded, we see all self IDs, hence all PHYs.

For each PHY whose self ID signals that it has an active link layer
attached, nodemgr tries to fetch and parse the configuration ROM.  If
nodemgr succeeded, it creates a "node entry" == an instance of struct
node entry.

Then, for each unit directory contained in the config ROM's root
directory, nodemgr creates a "unit directory" == an instance of struct
unit_directory.

Linux1394 high-level drivers are bound to instances of struct
unit_directory if there are matches between the high-level driver's
id_table and respective entries in the unit directory.  As first step of
the binding, the driver's .probe() method is called with this unit
directory as argument.  If the .probe() fails, the driver is AFAIK
unbound again right away.

If the .probe() succeeded, the .update() method will later be called,
with this unit directory as argument, whenever
  - the bus on which the respective node sits had a reset,
  - nodemgr succeeded to re-read the config ROM of the respective
    node,
  - nodemgr determined that the unit directory is still there.

So, a lot of different things can happen to prevent .update() calls from
happening.

The ieee1394 driver in Linux 2.4 has a minimal procfs interface in
/proc/bus/ieee1394.  This should give you a little bit information about
what the nodemgr was able to gather from the bus, in addition to what is
logged in the kernel log.
-- 
Stefan Richter
-=====-==--- ---= -===-
http://arcgraph.de/sr/



