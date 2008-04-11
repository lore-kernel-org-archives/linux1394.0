Date: Fri, 11 Apr 2008 16:27:59 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: [PATCH] ieee1394 : limit early node speed to host interface speed
Message-ID: <20080411142759.GA30293@frolo.macqel>
References: <20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
	<20080410210902.GA20664@frolo.macqel>
	<20080411134119.GA27695@frolo.macqel>
MIME-Version: 1.0
In-Reply-To: <20080411134119.GA27695@frolo.macqel>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

On Fri, Apr 11, 2008 at 03:41:19PM +0200, Philippe De Muyter wrote:
> I have seen an interesting code segment that tries to limit the speed in
> nodemgr:c::nodemgr_node_scan_one :
> 
>         /* Prepare for speed probe which occurs when reading the ROM */
>         speed = &(host->speed[NODEID_TO_NODE(nodeid)]);
>         if (*speed > host->csr.lnk_spd)
>                 *speed = host->csr.lnk_spd;
>         ci->speed_unverified = *speed > IEEE1394_SPEED_100;
> 
> but nodemgr.c::nodemgr_node_scan_one is called by nodemgr.c::nodemgr_node_scan
> which is called in nodemgr.c::nodemgr_host_thread after the call to
> nodemgr.c::nodemgr_do_irm_duties :(
> 
> Should this snippet not be executed before build_speed_map ?

The following patch limits the node speed to the host interface speed,
before using it.

Signed-off-by: Philippe De Muyter <phdm@localhost>

--- a/drivers/ieee1394/ieee1394_core.c	2008-01-24 23:58:37.000000000 +0100
+++ b/drivers/ieee1394/ieee1394_core.c	2008-04-11 15:08:09.000000000 +0200
@@ -372,7 +374,9 @@
 			if (sid->port1 == SELFID_PORT_CHILD) cldcnt[n]++;
 			if (sid->port2 == SELFID_PORT_CHILD) cldcnt[n]++;
 
 			speedcap[n] = sid->speed;
+			if (speedcap[n] > host->csr.lnk_spd)
+				speedcap[n] = host->csr.lnk_spd;
 			n--;
 		}
 	}



