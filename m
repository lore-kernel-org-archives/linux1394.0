Message-ID: <20040528221133.63564.qmail@web40607.mail.yahoo.com>
From: Vladimir Avdonin <vldmrrr@yahoo.com>
Subject: libraw raw1394_iso_recv_init undefined when called from pthread
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May 28 15:12:09 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

The thread that I create for ISO receive dies with the following message:

./nScan: relocation error: ./nScan: undefined symbol: raw1394_iso_recv_init

It does successfully complete calls to raw1394_new_handle and raw1394_set_port
prior to dying in raw1394_iso_recv_init. Any idea what could be wrong with this
particular function?

I've got the same results with libraw1394-0.10.0 and libraw1394-0.10.1
Here is the linker command:

g++  -Wall -g -fmessage-length=0 -I/usr/lib/wx/include/gtk-2.4
-DGTK_NO_CHECK_CASTS -D__WXGTK__ -D_FILE_OFFSET_BITS=64 -D_LARGE_FILES   -o
nScan  nScan.o -pthread -lwx_gtk-2.4 -lraw1394

Thanks.
Vladimir


	
		
__________________________________
Do you Yahoo!?
Friends.  Fun.  Try the all-new Yahoo! Messenger.
http://messenger.yahoo.com/ 



