From: t-stop@gmx.de
MIME-Version: 1.0
References: <1083938573.17511.1.camel@HI260045.de.bosch.com>
Subject: Re: Tool to send async packets (maybe from file)
Message-ID: <12787.1083942745@www47.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  7 08:13:02 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

nothing easier than that. Why not taking iso data? You could use the testraw
-tool in the libraw1394 package.
For async data you will have to open your file --->

fopen 
...
fread
..
and send the buffer via:
int raw1394_write(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                  size_t length, quadlet_t *data); 

Matthias


> Hi,
> 
> does anybody has a small tool that sends out packets (async) maybe
> readed from a file. I just need traffic on the bus to test something ;)
> 
> Bye
> 
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by Sleepycat Software
> Learn developer strategies Cisco, Motorola, Ericsson & Lucent use to 
> deliver higher performing products faster, at low TCO.
> http://www.sleepycat.com/telcomwpreg.php?From=osdnemail3
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




