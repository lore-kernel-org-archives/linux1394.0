Subject: PATCH: csr-693
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1037665644.5306.227.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-cArqkyioENZjCc5/PHJA"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 16:29:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-cArqkyioENZjCc5/PHJA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Ben,
I've looked over the handling of big/little endian parameters in
lock_regs() and lock64_regs().  They do look correct.  The parameters
data and arg are converted from big endian to cpu endian so that
operations can be done in the cpu native format.  The result is
converted back to big endian from cpu endian as it is written to
parameter *store.

The algorithms for bandwidth_available and channels_available are taken
from tables 8-3B and 8-3C of the IEEE 1394a-2000 spec.

This patch covers only the additional CSR registers as defined in
1394a-2000 and recommended compare-and-swap algorithms for certain
registers.  This patch is a pre-requisite for GASP support.  It depends
on nothing else so it can be evaluated and applied separately.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-cArqkyioENZjCc5/PHJA
Content-Disposition: attachment; filename=csr-693.patch
Content-Type: text/x-patch; name=csr-693.patch; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

diff -urN trunk-693/csr.c ieee1394/csr.c
--- trunk-693/csr.c	Sat Oct 26 19:02:05 2002
+++ ieee1394/csr.c	Mon Nov 18 16:24:55 2002
@@ -54,8 +54,15 @@
=20
         host->csr.bus=5Fmanager=5Fid =3D 0x3f;
         host->csr.bandwidth=5Favailable =3D 4915;
-        host->csr.channels=5Favailable=5Fhi =3D ~0;
+	host->csr.channels=5Favailable=5Fhi =3D 0xfffffffe;	/* pre-alloc ch 31 pe=
r 1394a-2000 */
         host->csr.channels=5Favailable=5Flo =3D ~0;
+	host->csr.broadcast=5Fchannel =3D 0x80000000 | 31;
+
+	if (host->is=5Firm) {
+		if (host->driver->hw=5Fcsr=5Freg) {
+			host->driver->hw=5Fcsr=5Freg(host, 2, 0xfffffffe, ~0);
+		}
+	}
=20
         host->csr.node=5Fids =3D host->node=5Fid << 16;
=20
@@ -95,8 +102,15 @@
         host->csr.bus=5Ftime              =3D 0;
         host->csr.bus=5Fmanager=5Fid        =3D 0x3f;
         host->csr.bandwidth=5Favailable   =3D 4915;
-        host->csr.channels=5Favailable=5Fhi =3D ~0;
+	host->csr.channels=5Favailable=5Fhi =3D 0xfffffffe;	/* pre-alloc ch 31 pe=
r 1394a-2000 */
         host->csr.channels=5Favailable=5Flo =3D ~0;
+	host->csr.broadcast=5Fchannel =3D 0x80000000 | 31;
+
+	if (host->is=5Firm) {
+		if (host->driver->hw=5Fcsr=5Freg) {
+			host->driver->hw=5Fcsr=5Freg(host, 2, 0xfffffffe, ~0);
+		}
+	}
 }
=20
 int hpsb=5Fupdate=5Fconfig=5From(struct hpsb=5Fhost *host, const quadlet=
=5Ft *new=5From,=20
@@ -268,6 +282,10 @@
                 *(buf++) =3D cpu=5Fto=5Fbe32(ret);
                 out;
=20
+	case CSR=5FBROADCAST=5FCHANNEL:
+		*(buf++) =3D cpu=5Fto=5Fbe32(host->csr.broadcast=5Fchannel);
+		out;
+
                 /* address gap to end - fall through to default */
         default:
                 return RCODE=5FADDRESS=5FERROR;
@@ -345,6 +363,12 @@
                 /* these are not writable, only lockable */
                 return RCODE=5FTYPE=5FERROR;
=20
+	case CSR=5FBROADCAST=5FCHANNEL:
+		/* only the valid bit can be written */
+		host->csr.broadcast=5Fchannel =3D (host->csr.broadcast=5Fchannel & ~0x40=
000000)
+                        | (be32=5Fto=5Fcpu(*data) & 0x40000000);
+		out;
+
                 /* address gap to end - fall through */
         default:
                 return RCODE=5FADDRESS=5FERROR;
@@ -373,6 +397,18 @@
         data =3D be32=5Fto=5Fcpu(data);
         arg =3D be32=5Fto=5Fcpu(arg);
=20
+	/* Is somebody releasing the broadcast=5Fchannel on us? */
+	if (csraddr =3D=3D CSR=5FCHANNELS=5FAVAILABLE=5FHI && (data & 0x1)) {
+		/* Note: this is may not be the right way to handle
+		 * the problem, so we should look into the proper way
+		 * eventually. */
+		HPSB=5FWARN("Node [" NODE=5FBUS=5FFMT "] wants to release "
+			  "broadcast channel 31.  Ignoring.",
+			  NODE=5FBUS=5FARGS(nodeid));
+
+		data &=3D ~0x1;	/* keep broadcast channel allocated */
+	}
+
         if (host->driver->hw=5Fcsr=5Freg) {
                 quadlet=5Ft old;
=20
@@ -389,23 +425,84 @@
         switch (csraddr) {
         case CSR=5FBUS=5FMANAGER=5FID:
                 regptr =3D &host->csr.bus=5Fmanager=5Fid;
+		*store =3D cpu=5Fto=5Fbe32(*regptr);
+		if (*regptr =3D=3D arg)
+			*regptr =3D data;
                 break;
=20
         case CSR=5FBANDWIDTH=5FAVAILABLE:
+        {
+                quadlet=5Ft bandwidth;
+                quadlet=5Ft old;
+                quadlet=5Ft new;
+
                 regptr =3D &host->csr.bandwidth=5Favailable;
+                old =3D *regptr;
+
+                /* bandwidth available algorithm adapted from IEEE 1394a-2=
000 spec */
+                if (arg > 0x1fff) {
+                        *store =3D cpu=5Fto=5Fbe32(old);	/* change nothing=
 */
+                        break;
+                }
+                data &=3D 0x1fff;
+                if (arg >=3D data) {
+                        /* allocate bandwidth */
+                        bandwidth =3D arg - data;
+                        if (old >=3D bandwidth) {
+                                new =3D old - bandwidth;
+                                *store =3D cpu=5Fto=5Fbe32(arg);
+                                *regptr =3D new;
+                        } else {
+                                *store =3D cpu=5Fto=5Fbe32(old);
+                        }
+                } else {
+                        /* deallocate bandwidth */
+                        bandwidth =3D data - arg;
+                        if (old + bandwidth < 0x2000) {
+                                new =3D old + bandwidth;
+                                *store =3D cpu=5Fto=5Fbe32(arg);
+                                *regptr =3D new;
+                        } else {
+                                *store =3D cpu=5Fto=5Fbe32(old);
+                        }
+                }
                 break;
+        }
=20
         case CSR=5FCHANNELS=5FAVAILABLE=5FHI:
+        {
+                /* Lock algorithm for CHANNELS=5FAVAILABLE as recommended =
by 1394a-2000 */
+                quadlet=5Ft affected=5Fchannels =3D arg ^ data;
+
                 regptr =3D &host->csr.channels=5Favailable=5Fhi;
+
+                if ((arg & affected=5Fchannels) =3D=3D (*regptr & affected=
=5Fchannels)) {
+                        *regptr ^=3D affected=5Fchannels;
+                        *store =3D cpu=5Fto=5Fbe32(arg);
+                } else {
+                        *store =3D cpu=5Fto=5Fbe32(*regptr);
+                }
+
                 break;
+        }
=20
         case CSR=5FCHANNELS=5FAVAILABLE=5FLO:
+        {
+                /* Lock algorithm for CHANNELS=5FAVAILABLE as recommended =
by 1394a-2000 */
+                quadlet=5Ft affected=5Fchannels =3D arg ^ data;
+
                 regptr =3D &host->csr.channels=5Favailable=5Flo;
+
+                if ((arg & affected=5Fchannels) =3D=3D (*regptr & affected=
=5Fchannels)) {
+                        *regptr ^=3D affected=5Fchannels;
+                        *store =3D cpu=5Fto=5Fbe32(arg);
+                } else {
+                        *store =3D cpu=5Fto=5Fbe32(*regptr);
+                }
                 break;
         }
+        }
=20
-        *store =3D cpu=5Fto=5Fbe32(*regptr);
-        if (*regptr =3D=3D arg) *regptr =3D data;
         spin=5Funlock=5Firqrestore(&host->csr.lock, flags);
=20
         return RCODE=5FCOMPLETE;
@@ -420,10 +517,7 @@
         case CSR=5FSPLIT=5FTIMEOUT=5FLO:
         case CSR=5FCYCLE=5FTIME:
         case CSR=5FBUS=5FTIME:
-        case CSR=5FBUS=5FMANAGER=5FID:
-        case CSR=5FBANDWIDTH=5FAVAILABLE:
-        case CSR=5FCHANNELS=5FAVAILABLE=5FHI:
-        case CSR=5FCHANNELS=5FAVAILABLE=5FLO:
+	case CSR=5FBROADCAST=5FCHANNEL:
                 return RCODE=5FTYPE=5FERROR;
=20
         case CSR=5FBUSY=5FTIMEOUT:
@@ -433,6 +527,97 @@
         }
 }
=20
+static int lock64=5Fregs(struct hpsb=5Fhost *host, int nodeid, octlet=5Ft =
* store,
+		       u64 addr, octlet=5Ft data, octlet=5Ft arg, int extcode, u16 fl)
+{
+	int csraddr =3D addr - CSR=5FREGISTER=5FBASE;
+	unsigned long flags;
+
+	data =3D be64=5Fto=5Fcpu(data);
+	arg =3D be64=5Fto=5Fcpu(arg);
+
+	if (csraddr & 0x3)
+		return RCODE=5FTYPE=5FERROR;
+
+	if (csraddr !=3D CSR=5FCHANNELS=5FAVAILABLE
+	    || extcode !=3D EXTCODE=5FCOMPARE=5FSWAP)
+		goto unsupported=5Flock64req;
+
+	/* Is somebody releasing the broadcast=5Fchannel on us? */
+	if (csraddr =3D=3D CSR=5FCHANNELS=5FAVAILABLE=5FHI && (data & 0x100000000=
ULL)) {
+		/* Note: this is may not be the right way to handle
+		 * the problem, so we should look into the proper way
+                 * eventually. */
+		HPSB=5FWARN("Node [" NODE=5FBUS=5FFMT "] wants to release "
+			  "broadcast channel 31.  Ignoring.",
+			  NODE=5FBUS=5FARGS(nodeid));
+
+		data &=3D ~0x100000000ULL;	/* keep broadcast channel allocated */
+	}
+
+	if (host->driver->hw=5Fcsr=5Freg) {
+		quadlet=5Ft data=5Fhi, data=5Flo;
+		quadlet=5Ft arg=5Fhi, arg=5Flo;
+		quadlet=5Ft old=5Fhi, old=5Flo;
+
+		data=5Fhi =3D data >> 32;
+		data=5Flo =3D data & 0xFFFFFFFF;
+		arg=5Fhi =3D arg >> 32;
+		arg=5Flo =3D arg & 0xFFFFFFFF;
+
+		old=5Fhi =3D host->driver->hw=5Fcsr=5Freg(host, (csraddr - CSR=5FBUS=5FM=
ANAGER=5FID) >> 2,
+                                                  data=5Fhi, arg=5Fhi);
+
+		old=5Flo =3D host->driver->hw=5Fcsr=5Freg(host, ((csraddr + 4) - CSR=5FB=
US=5FMANAGER=5FID) >> 2,
+                                                  data=5Flo, arg=5Flo);
+
+		*store =3D cpu=5Fto=5Fbe64(((octlet=5Ft)old=5Fhi << 32) | old=5Flo);
+	} else {
+		octlet=5Ft old;
+		octlet=5Ft affected=5Fchannels =3D arg ^ data;
+
+		spin=5Flock=5Firqsave(&host->csr.lock, flags);
+
+		old =3D ((octlet=5Ft)host->csr.channels=5Favailable=5Fhi << 32) | host->=
csr.channels=5Favailable=5Flo;
+
+		if ((arg & affected=5Fchannels) =3D=3D (old & affected=5Fchannels)) {
+			host->csr.channels=5Favailable=5Fhi ^=3D (affected=5Fchannels >> 32);
+			host->csr.channels=5Favailable=5Flo ^=3D (affected=5Fchannels & 0xfffff=
fff);
+			*store =3D cpu=5Fto=5Fbe64(arg);
+		} else {
+			*store =3D cpu=5Fto=5Fbe64(old);
+		}
+
+		spin=5Funlock=5Firqrestore(&host->csr.lock, flags);
+	}
+
+	/* Is somebody erroneously releasing the broadcast=5Fchannel on us? */
+	if (host->csr.channels=5Favailable=5Fhi & 0x1)
+		host->csr.channels=5Favailable=5Fhi &=3D ~0x1;
+
+	return RCODE=5FCOMPLETE;
+
+ unsupported=5Flock64req:
+	switch (csraddr) {
+	case CSR=5FSTATE=5FCLEAR:
+	case CSR=5FSTATE=5FSET:
+	case CSR=5FRESET=5FSTART:
+	case CSR=5FNODE=5FIDS:
+	case CSR=5FSPLIT=5FTIMEOUT=5FHI:
+	case CSR=5FSPLIT=5FTIMEOUT=5FLO:
+	case CSR=5FCYCLE=5FTIME:
+	case CSR=5FBUS=5FTIME:
+	case CSR=5FBUS=5FMANAGER=5FID:
+	case CSR=5FBROADCAST=5FCHANNEL:
+	case CSR=5FBUSY=5FTIMEOUT:
+	case CSR=5FBANDWIDTH=5FAVAILABLE:
+		return RCODE=5FTYPE=5FERROR;
+
+	default:
+		return RCODE=5FADDRESS=5FERROR;
+	}
+}
+
 static int write=5Ffcp(struct hpsb=5Fhost *host, int nodeid, int dest,
 		     quadlet=5Ft *data, u64 addr, unsigned int length, u16 flags)
 {
@@ -474,6 +659,7 @@
         .read =3D read=5Fregs,
         .write =3D write=5Fregs,
         .lock =3D lock=5Fregs,
+	.lock64 =3D lock64=5Fregs,
 };
=20
 static struct hpsb=5Fhighlevel *hl;
diff -urN trunk-693/csr.h ieee1394/csr.h
--- trunk-693/csr.h	Sat Nov 16 11:18:37 2002
+++ ieee1394/csr.h	Mon Nov 18 15:57:12 2002
@@ -42,6 +42,7 @@
         quadlet=5Ft bus=5Fmanager=5Fid;
         quadlet=5Ft bandwidth=5Favailable;
         quadlet=5Ft channels=5Favailable=5Fhi, channels=5Favailable=5Flo;
+	quadlet=5Ft broadcast=5Fchannel;
=20
         quadlet=5Ft *rom;
         size=5Ft rom=5Fsize;

--=-cArqkyioENZjCc5/PHJA--




