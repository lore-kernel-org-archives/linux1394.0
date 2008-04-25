Message-ID: <c884160d0804251053x2e2fe5adp5cec5a78e5b11e44@mail.gmail.com>
Date: Sat, 26 Apr 2008 01:53:47 +0800
From: "=?GB2312?B?0uDvo7PC?=" <yizheng.chen@gmail.com>
Subject: problems about RAW1394_DMA_PACKET_PER_BUFFER in iso transmission
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dear all:
I encounter a problem in iso transmission:
I want to use 1394 for the real-time communication between two PCs use
iso transmission. So it's desirable that the receiver should deliver
the packet received as soon as possible. In this case, should I use
the "RAW1394_DMA_PACKET_PER_BUFFER" instead of
"RAW1394_DMA_BUFFERFILL" for raw1394_iso_recv_init? But the PC which
is the receiver makes "di, di" sounds while receiving packets, and the
contents of the packets displayed  are strange characters when using
"RAW1394_DMA_PACKET_PER_BUFFER". I do not have this problem when using
RAW1394_DMA_BUFFERFILL.
I also try to use "raw1394_iso_recv_flush" each time in the main
cycle, and set the number of packets to be buffered to 1 in the
raw1394_iso_recv_init when using RAW1394_DMA_BUFFERFILL. But it seems
useless: e.g., the sequence number of the packet in the receiver
(displayed in the receive handler) always lags 10~100 behind of that
in the sender (displayed in the raw1394_iso_xmit_writes).
My packet size is less than 100 bytes. I doubt the problem is due to
the wrong parameters set in the function? Could anyone please give me
some advice? Thanks very much!

my codes are as follows:
sender:
void prepareXmit(raw1394handle_t handle)
{
       if(raw1394_iso_xmit_init(handle,
                               NULL,
                               1,
                               100,
                               SCH,//macro, send chanel
                               RAW1394_ISO_SPEED_400,
                               1))
       {
               perror("raw1394_iso_xmit_init");
               exit(1);
       }

       if(raw1394_iso_xmit_start(handle, -1, -1))
       {
               perror("raw1394_iso_xmit_start");
               exit(1);
       }

}


receiver:
void prepareRecv(raw1394handle_t handle)
{

       if(raw1394_iso_recv_init(handle,
                               myISOGetter,
                               500,
                               MAX_PACKET_SIZE,
                               LCH,//macro, listen chanel
                                             RAW1394_DMA_BUFFERFILL,
                               1))
       {
               perror("raw1394_iso_recv_init");
               exit(1);
       }

       if(raw1394_iso_recv_start(handle, -1, 0xF, 0))
       {
               perror("raw1394_iso_recv_start");
               exit(1);
       }

}

in the recv thread:
main cycle:
       while (1)
       {

               if(poll( raw1394_poll, 1, 10) == -1)
               {
                       perror("poll");
                       return -1;
               }

               if (raw1394_poll.revents & POLLIN)
               {
                       if(raw1394_loop_iterate(recv_handle))
                       {
                               perror("raw1394_loop_iterate");
                               return -1;
                       }

               }

               if(raw1394_iso_recv_flush(recv_handle))
               {
                       perror("raw1394_flush");
                       return 1;
               }

       }//while



