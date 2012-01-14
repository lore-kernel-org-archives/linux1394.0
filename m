From: Alexander Neundorf <neundorf@kde.org>
Subject: anybody using raw1394_iso_recv_flush(); ?
Date: Sat, 14 Jan 2012 18:44:36 +0100
MIME-Version: 1.0
Message-Id: <201201141844.37015.neundorf@kde.org>
Reply-To: neundorf@kde.org
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: linux1394-devel@lists.sf.net

Hi,

I noticed that libraw1394 does not support raw1394_iso_recv_flush() for the 
juju stack:

int fw_iso_recv_flush(fw_handle_t handle)
{
   /* FIXME: huh, we'll need kernel support here... */
   return 0;
}

For the old stack it is the ioctl RAW1394_IOC_ISO_RECV_FLUSH:

int ieee1394_iso_recv_flush(ieee1394handle_t handle)
{
   if (handle->iso_mode != ISO_RECV) {
      errno = EINVAL;
      return -1;
   }
   return ioctl(handle->fd, RAW1394_IOC_ISO_RECV_FLUSH, 0);
}


Are there plans to implement this also for the juju stack ? Or am I the only 
one interested in this ?

Alex

