From: "Jazz ran" <jazzran@hotmail.com>
Subject: Isochronous Transmission Problems
Mime-Version: 1.0
Message-ID: <BAY2-F22ivlQoMuDGzx0000c6c5@hotmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug  7 04:37:08 2004
Content-Type: text/plain; charset=iso-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I try to trasmit in Isochronous mode over Firewire, but i have a problem 
with raw1394_loop_iterate(). This function hangs up the program and the 
transmission stops. I don't know the reason.

The code to initiate Isochronous transmission is:

if(!raw1394_iso_xmit_init(handle,send_pkt,1,60,0,RAW1394_ISO_SPEED_100,1))
    {
    if(!raw1394_iso_xmit_start(handle,-1,0))
     {
          while(1) raw1394_loop_iterate(handle);

send_pkt function only write in buffer a char[60] an modify *len=60.

I try to start and stop the transmission to call raw1394_loop_iterate and 
trasmit only one packet, but it also hangs up.

I hope somebody can help me.

Thanks.

_________________________________________________________________
La información más fresca desde diferentes puntos de vista en la Revista de 
Prensa de MSN. http://es.newsbot.msn.com/




