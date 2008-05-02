Message-ID: <c884160d0805021203t96ddfa4h4a133b1f9202536c@mail.gmail.com>
Date: Sat, 3 May 2008 03:03:21 +0800
From: "=?GB2312?B?0uDvo7PC?=" <yizheng.chen@gmail.com>
Subject: Packets buffering problem in iso transmission
MIME-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

Dear all:
    I encounter a problem with iso transmission. I set the irq to
1,but it seems some packets are still buffered before being
delivered.(some test results are as follows) How can one packet be
delivered as soon as possible when it is received from the bus?

BTW, could anyone please tell me how to reply in the same topic in the
list? I just find [prev in list] [next in list] [prev in thread] [next
in thread] in the tool bar...Thanks very much!

some test results and send/recv codes:
The sender sends a packet every 20 ms. From the results below, we can
see that the first packet received in a batch comes with a very large
interval, that is, the number of packets buffered multiply the send
interval 20ms.

The results of a batch of packets received:
# ComputationThread =3D 1275725.000000 (us)//The first interval is very
large. I do not know why there are still about 60 packets below are
buffered before my recv handler is called. 60 packet=D7 20ms is
approximately this interval 1200ms.(the interval begins from the last
packets received in the previous  batch)
# ComputationThread =3D 104.000000 (us)
# ComputationThread =3D 71.000000 (us)
# ComputationThread =3D 68.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 66.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 119.000000 (us)
# ComputationThread =3D 69.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 111.000000 (us)
# ComputationThread =3D 69.000000 (us)
# ComputationThread =3D 67.000000 (us)
# ComputationThread =3D 108.000000 (us)

My codes are as follows:
void prepareXmit(raw1394handle_t handle)
{
	if(raw1394_iso_xmit_init(handle,
				NULL,//myISOSender
				1,
				sizeof("Hello World 12345678\n"),
				SCH,//chaneel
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
Then I use raw1394_iso_xmit_write to send data.

void prepareRecv(raw1394handle_t handle)
{
	if(raw1394_iso_multichannel_recv_init(handle,
					      myISOGetter,
					      1024,
					      MAX_PACKET_SIZE,
					      1)) {//The irq is 1
		perror("raw1394_iso_recv_init");
		exit(1);
	}

	if(raw1394_iso_recv_start(handle, -1, 0xF, 0)) {
		perror("raw1394_iso_recv_start");
		exit(1);
	}

	u_int64_t mask =3D 0xFFFFFFFF;
	if(raw1394_iso_recv_set_channel_mask(handle, mask))
	{
		perror("raw1394_iso_recv_set_channel_mask");
		exit(1);
	}
}



