From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: Re: errorcode after asynchronous transmission
References: <200403231600.38901.alois.flamme@gmx.de> <2227.1080112391@www65.gmx.net>
In-Reply-To: <2227.1080112391@www65.gmx.net>
MIME-Version: 1.0
Message-Id: <200403251602.18639.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 25 07:04:09 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux1394-devel@lists.sourceforge.net

Thank you for the concrete response ;-) I've written some lines in  C just =
to=20
check if there is some error in my kylix code. But there's always the same=
=20
errorcode. Here is the example

void taghandler(raw1394handle_t handle, unsigned long tag,
                             raw1394_errcode_t err){
  printf("Tag: %u\nErrCode: %u\nErrNo:=20
%u\n",tag,err,raw1394_errcode_to_errno(err));

}
=20=20

void main(){
=20=20
  handle =3D raw1394_new_handle();
  if (handle) {
    printf(stdout,"successfully got handle\n");

    int AdapterNumber;
    AdapterNumber =3D 0;
    if (raw1394_set_port(handle, AdapterNumber) < 0) {
      perror("couldn't set port");
      exit(1);
    }

    raw1394_set_tag_handler(handle,taghandler);
=20=20=20=20
    int length=3D8;=20
    char buffer[length];
=20=20=20=20
    int addr;
    addr =3D 0xff000000;
    int node=3D0xffc0;
    quadlet_t * buf =3D (quadlet_t*)buffer;
=20=20=20=20
    if(!(raw1394_start_write(handle,node,addr,length,buf,123))){
      fprintf(stdout,"failed write: node_id 0x%x, addr 0x%x, length %d, buf=
=20
%d\n",node,addr,length,buf) ;
    }else {
      fprintf(stdout,"write: node_id 0x%x, addr %x, length %d, buf=20
%d\n",node,addr,length,buf) ;
    }
    raw1394_loop_iterate(handle);
=20=20=20=20
  }
}


The output of this little testprogram is:

write: node_id 0xffc0, addr ff000000, length 8, buf bffffc1c=20
Tag: 123=20
ErrCode: 65551=20
ErrNo: 0=20

This result is the same if there is a registered addressspace at addr ffff=
=20
ff000000 at node ffc0 or not.=20

Bye
Alois





Am Mittwoch, 24. M=E4rz 2004 08:13 schrieb Alexander Neundorf:
> > Hi all,
> > I solved the problem of registering only 128 kb arm-addresspace. Now I
> > use
> >
> > Kernel 2.6 so everything works fine and nothing has to be pached. But
> > once
> >
> > again I've got a Problem. I'll do an asynchronous transmission between
> > two
> >
> > linux boxes. After raw1394_start_write I'll check the errorcode to deci=
de
> >
> > whether it was successfully or not. But I always get the same Errorcode
> > by
> >
> > the TagHandler namely 0x0001000A. It doesn't make any difference if the=
re
> > is a registered addressspace at the other node or not. Am I doing
> > anything
> >
> > wrong?
>
> To answer your question: probably ;-)
>
> Can you please provide some more information ? E.g. some lines of code ?
>
> Bye
> Alex




