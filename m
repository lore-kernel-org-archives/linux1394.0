Message-ID: <4B59F1B2.8000502@s5r6.in-berlin.de>
Date: Fri, 22 Jan 2010 19:42:58 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 2.0.4 bug fixes - correction
References: <C5029C549AA03148AF1B73C0F27DC86D0152843C@mse2003.vanteonrdc.vanteon.com>
	<27dd34e61001221011u61a31ddatd3545fffe7f34146@mail.gmail.com>
In-Reply-To: <27dd34e61001221011u61a31ddatd3545fffe7f34146@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

> On Fri, Jan 22, 2010 at 9:15 AM, Thireos, Mike <mthireos@vanteon.com> wrot=
e:
>> Hi Dan:
>>
>> In my debugging I found a couple of issues in the code (2.0.4) when using
>> the Juju driver from kernel 2.6.27.38. I have included fw.c with my fixes
>> comment with my initials (MPT) for review. Please let me know your opini=
on.

Thanks for looking into this.  There was a thread about it before, but I
haven't had the drive to follow up on it with patches yet.
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13330

>> I wasn=E2=80=99t sure of the process for submitting fixes so I thought I=
 would just
>> send you this email.
>=20
> Please resend this in unified diff without your MPT comment lines.
> That is the conventional standard for submitting patches. Also,
> include the linux1394-devel mailing list. Thanks.
>=20
>> 1.      Handle_lost_device was never being called.
>>
>> // MPT BUG FIX- driver sets POLLHUP | POLLERR
>>
>> //if (events =3D=3D EPOLLHUP)
>>
>>  if (events & EPOLLHUP)
>>
>>  {
>>
>>         //        printf ("handle_device_event: handle:%x received EPOLL=
HUP
>> (%x) device idx:%d\n",handle, events, i);
>>
>>         return handle_lost_device(fwhandle, i);
>>
>>   }

Yep,
http://thread.gmane.org/gmane.linux.kernel.firewire.devel/13330/focus=3D134=
31

>> 2.      Fw_set_port incorrectly assigned remote device fd as ioctl_fd in=
 the
>> handle. When the remote device is removed, we lose our address registrat=
ion
>> and can no longer receive data from other devices. I moved the handle
>> assignments underneath the local node check to make sure we save our loc=
al
>> nodes data.
>>
>> // MPT BUG FIX
>>
>> // assign handle data for local node only, otherwise we are confused aft=
er
>> bus reset, we lose address registration be ioctl_fd was for a remote dev=
ice
>> and was removed
>>
>> if (reset.node_id =3D=3D reset.local_node_id)
>>
>> {
>>
>>         handle->local_device =3D &handle->devices[i];
>>
>>         handle->generation =3D reset.generation;
>>
>>         handle->abi_version =3D get_info.version;
>>
>>         if (handle->iso.filename =3D=3D NULL)
>>
>>         {
>>
>>                        memcpy(&handle->reset, &reset, sizeof handle->res=
et);
>>
>>                        handle->iso.filename =3D handle->devices[i].filen=
ame;
>>
>>                        handle->ioctl_fd =3D fd;
>>
>>          }
>>
>> }

This is wrong.  On most installations, processes will have no access
permission to device files of the local node.

We should prefer the local node as ioctl_fd and as iso fd but we cannot
rely on its availability.  The bug that the ioctl_fd may get lost due to
device removal needs to be fixed differently.

>> 3.      Scan_devices. I changed this to make sure we counted local ports
>> correctly before I found the fw_set_port problem. This code is clearer t=
hat
>> we are looking for local ports.
>>
>>
>>
>> // MPT BUG FIX - only add local nodes as ports
>>
>> //    remote devices appear in the list as well
>>
>> if (reset.node_id =3D=3D reset.local_node_id) {
>>
>>         fname_str_sz =3D sizeof(ports[i].device_file) - 1;
>>
>>         strncpy(ports[i].device_file, filename, fname_str_sz);
>>
>>         ports[i].device_file[fname_str_sz] =3D '\0';
>>
>>         ports[i].node_count =3D (reset.root_node_id & 0x3f) + 1;
>>
>>         ports[i].card =3D get_info.card;
>>
>>         i++;
>>
>> }

See above.  In this regard, I am not aware of a bug in libraw1394.  So
far it always counted the number of (accessible) buses correctly here,
independent on how many nodes were present on the buses.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- ---=3D =3D-=3D=3D-
http://arcgraph.de/sr/



