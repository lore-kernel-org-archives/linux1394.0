Subject: Re: bug in libavc1394
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OFACA64B6F.487B9B5E-ON48256C6B.00106A92-48256C6B.00122B25@itri.org.tw>
References: <OFACA64B6F.487B9B5E-ON48256C6B.00106A92-48256C6B.00122B25@itri.org.tw>
Message-Id: <1036809819.7480.8.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov  8 18:53:58 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: LYChen@ITRI.ORG.TW
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, joe@ITRI.ORG.TW

Hi, I maintain libavc1394. I have modified it already since the version
you have to poll the raw1394 fd before calling raw1394_loop_iterate().
This fixes the blocking issue. I am trying to understand the order of
the response/request packet issue and how that manifests itself up
through libraw1394 and the fcp callback. Are you saying that without the
test in your patch and when the situation occurs, then libavc1394 does
not receive the response data?
Can you test the current release version of libavc1394 to see if it
fixes your problem as is?

On Thu, 2002-11-07 at 22:15, LYChen@ITRI.ORG.TW wrote:
> 
> 
> Hi, I am the first time to propose here.
> 
> I wrote a program using libavc1394-0.3.1 and libraw1394-0.9.0
> in Linux kernel 2.4.18 to send AVC commands to an AVC device.
> When I tested my program, it sometimes hanged. I found that
> this situation always happened when two interrupts occured
> successively. These two interrupts are "Got RSPkt interrupt"
> and "Got RQPkt interrupt". These are messages in ohci1394.c.
> They indicate "got Response Packet" and "got Request Packet"
> respectively. I will describe the reason below.
> 
> When the program used "avc1394_transaction_block" (I used
> avc1394_transaction_block in my program), it would call
> "avc1394_send_command_block" (avc1394_simple.c line 135).
> Then the program finally called the system call "write" to
> send the packet, and called "raw1394_loop_iterate" to wait for
> the response packet. (See "raw1394_write" in
> libraw1394-0.9.0/src/readwrite.c)
> 
> If those two interrupts occured successively, the 1394 driver
> would process the latter interrupt first. This interrupt indicate
> that we got the write request packet sent by the AVC devcie with
> AVC response data. Therefore the AVC response data would be
> stored in g_fcp_response first. Next, it would process the former
> interrupt which indicate that we got write response packet, and
> the procedure would return to "avc1394_transaction_block". Then
> the program called "raw1394_loop_iterate" (avc1394_simple.c
> line 141) to wait for AVC response data. But the data has gotten,
> so the program would hang in the system call "read".
> (/libraw1394-0.9.0/src/eventloop.c line 25) (It would call
> "raw1394_read" in ieee1394/raw1394.c, and hanged at line 392)
> 
> We added some code as below to fix this bug.
> 
> avc1394_simple.c :
> 
> quadlet_t avc1394_transaction (raw1394handle_t handle, nodeid_t node,
>                            quadlet_t quadlet, int retry)
> {
>       .....
>       do {
>             .....
>       }
> 
> +     if(g_fcp_response[0] == 0) {
>             raw1394_loop_iterate(handle);
> +     }
> 
> quadlet_t *avc1394_transaction_block (raw1394handle_t handle, nodeid_t
> node,
>                                   quadlet_t *buf, int len, int retry)
> {
>       .....
>       do {
>             .....
>       }
> 
> +     if(g_fcp_response[0] == 0) {
>             raw1394_loop_iterate(handle);
> +     }
> 
> 
> 
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by: See the NEW Palm 
> Tungsten T handheld. Power & Color in a compact size!
> http://ads.sourceforge.net/cgi-bin/redirect.pl?palm0001en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel





