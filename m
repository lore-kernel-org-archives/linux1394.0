Message-ID: <533df3cf05081013492a30a6bd@mail.gmail.com>
From: Michal Porzuczek <mporzuczek@gmail.com>
Subject: Re: Some Questions about Libraw1394 Please Help
In-Reply-To: <42F9FE75.70409@s5r6.in-berlin.de>
Mime-Version: 1.0
References: <533df3cf050809064860636df9@mail.gmail.com>
	 <42F9FE75.70409@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 10 13:50:19 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Hi,

Sorry I didn't get the reply, not sure why.

I looked at the camera and I got the following information:

#define IEEE1394_MasterResponseAddress  0xF8000000L

  // this is the FireWire address space for the master (PC / driver) to get=
   //
  // and detect response telegrams.   -> cameras write telegrams to address=
:  //
  //           0xFFFF_0000_0000 + <IEEE1394_MasterResponseAddress>         =
   //

#define IEEE1394_CameraCommandAddress   0xFA000000L

  // this is the FireWire address space for the client (pco.camera) to
get and //
  // detect command telegrams.   -> master (PC) write telegrams to
address:    //
  //          0xFFFF_0000_0000 + <IEEE1394_CameraCommandAddress>=20=20=20=
=20=20=20=20=20=20

now I'm just wondering cause I'm not getting any response what is
wrong with this snippet of code:

quadlet_t command =3D 0x10011000;
raw1394_write(handle, raw1394_get_local_id(handle),0xFA000000L ,4,&command)
command =3D 0x05160000;
raw1394_write(handle, raw1394_get_local_id(handle),0xFA000000L ,4,&command)=
);
raw1394_loop_iterate(handle);

What I'm trying to do is send 10011000516 to the camera and as a
result I should get 10019000170100011110####################00116 as a
response

Furthermore, what is a physical packet write? I have tried doing a
physical one and it sends the information....I don't get a response
but at least the write is successful.

Also I have just checked the dmessage and it seems that whenever the
camera is on and I run the testlibraw program I get the following
message:

ieee1394: hpsb_update_config_rom() is deprecated
ieee1394: Failed to generate Configuration ROM image for host 0

Thanks,

Michal



