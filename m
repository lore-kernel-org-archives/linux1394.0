Message-ID: <1035189040.3db3bb30ec143@imap.ru.ac.za>
From: Melekam Tsegaye <g98t4414@campus.ru.ac.za>
Subject: More driver questions
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 21 01:32:01 2002
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All

raw1394_open uses struct file_info to store session data for each open call and 
saves a reference to this structure in flip->private_data for use with the 
other file ops. It also uses a single driver wide highlevel handle (obtained in 
init_raw1394) for every application that gets a handle through the system open 
call.

I was thinking of using a new highlevel handle for every application. 
i.e In the the open fop, I would do hpsb_register_highlevel and save the handle
in some session specific structure which I save in flip->private_data for use 
in other fops.

Later on, in response to an application request, I would also be able to do 
hpsb_register_addrspace using that application's highlevel handle. When I call
hpsb_register_addrspace I would also pass the session data strucure in the 
private_data field of hpsb_address_ops (I added this field to 
hpsb_register_addrspace). 

e.g
stuct hpsb_address_ops {
{
  int (*write)(struct hpsb_host * host,int nodeid,int destid, 
    quadlet_t * data, u64 addr,unsigned int length, u16 flags, void * pparam);
  ...
  void * private_data;
};

and in places like highlevel_write I would have

...

as->op->write(host,nodeid,destid,data,addr,partlength,flags,
     as->op->private_data);

...

The same sort of thing is done for hpsb_highlevel_ops as well
e.g
struct hpsb_highlevel_ops
{ ...
   void (*iso_receive) (struct hpsb_host * host,int channel, quadlet_t data,
      unsigned int length,void * pparam); 
  ...
   void * private_data;
};

in highlevel_iso_write I'd have
hl->op->iso_receive(host,channel,data, length, hl->op->private_data);


Is that a better/worse approach than raw1394 takes ?


Cheers
-Melekam





